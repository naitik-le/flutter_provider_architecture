import 'dart:convert';
import 'package:flutter_provider_architecture/core/api/api_client.dart';
import 'package:flutter_provider_architecture/core/database/sync/sync_task.dart';
import 'package:flutter_provider_architecture/core/providers/connectivity_provider.dart';
import 'package:flutter_provider_architecture/core/storage/shared_pref_service.dart';
import 'package:flutter_provider_architecture/core/utils/app_logger.dart';
import 'package:flutter_provider_architecture/core/utils/encryption_utils.dart';

/// Central offline queue manager replaying queued requests when connection restores.
class SyncManager {
  /// Constructor.
  SyncManager(this._apiClient, this._storage, this._connectivity) {
    _connectivity.addListener(_onNetworkStateChanged);
  }

  final ApiClient _apiClient;
  final SharedPrefService _storage;
  final ConnectivityProvider _connectivity;

  static const String _syncQueueKey = 'offline_sync_queue';
  bool _isProcessing = false;

  void _onNetworkStateChanged() {
    if (_connectivity.isConnected) {
      AppLogger.info(
          '🌐 Internet restored! Triggering offline sync task replay...',);
      processQueue();
    }
  }

  /// Add a REST request to the offline sync task queue.
  Future<void> queueRequest({
    required String url,
    required String method,
    dynamic body,
  }) async {
    final task = SyncTask(
      id: EncryptionUtils.generateUUID(),
      url: url,
      method: method,
      body: body != null ? json.encode(body) : null,
      createdAt: DateTime.now(),
    );

    final queue = await _getQueue();
    queue.add(task);
    await _saveQueue(queue);

    AppLogger.info(
        '📥 Request added to offline sync queue [${task.method} ${task.url}]',);

    if (_connectivity.isConnected) {
      processQueue();
    }
  }

  /// Process all pending tasks in the queue sequentially.
  Future<void> processQueue() async {
    if (_isProcessing) return;
    _isProcessing = true;

    try {
      final queue = await _getQueue();
      if (queue.isEmpty) {
        _isProcessing = false;
        return;
      }

      AppLogger.info('🔄 Processing ${queue.length} offline sync tasks...');
      final failedTasks = <SyncTask>[];

      for (final task in queue) {
        if (!_connectivity.isConnected) {
          AppLogger.warning('🌐 Connectivity lost mid-sync. Stopping process.');
          failedTasks.add(task);
          continue;
        }

        final success = await _replayTask(task);
        if (!success) {
          final updatedTask = task.incrementRetry();
          if (updatedTask.retryCount < 5) {
            failedTasks.add(updatedTask);
            AppLogger.warning(
                '⚠️ Replay failed. Task scheduled for retry [Attempts: ${updatedTask.retryCount}]',);
          } else {
            AppLogger.error(
                '❌ Task exceeded max retries. Dropping: ${task.url}',);
          }
        }
      }

      await _saveQueue(failedTasks);
      AppLogger.info(
          '✅ Offline sync queue processing completed. Remaining tasks: ${failedTasks.length}',);
    } catch (e) {
      AppLogger.error('Error processing sync queue', error: e);
    } finally {
      _isProcessing = false;
    }
  }

  Future<bool> _replayTask(SyncTask task) async {
    try {
      final dynamic decodedBody =
          task.body != null ? json.decode(task.body!) : null;

      switch (task.method.toUpperCase()) {
        case 'POST':
          await _apiClient.post(task.url, data: decodedBody);
          break;
        case 'PUT':
          await _apiClient.put(task.url, data: decodedBody);
          break;
        case 'DELETE':
          await _apiClient.delete(task.url, data: decodedBody);
          break;
        default:
          throw UnsupportedError('Unsupported sync method: ${task.method}');
      }
      return true;
    } catch (e) {
      AppLogger.warning(
          'Offline sync replay failed for [${task.method} ${task.url}]',
          tag: e.toString(),);
      return false;
    }
  }

  Future<List<SyncTask>> _getQueue() async {
    final cached = await _storage.getString(_syncQueueKey);
    if (cached == null || cached.isEmpty) return [];

    try {
      final List<dynamic> rawList = json.decode(cached);
      return rawList
          .map((item) => SyncTask.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> _saveQueue(List<SyncTask> queue) async {
    final jsonStr = json.encode(queue.map((task) => task.toJson()).toList());
    await _storage.setString(_syncQueueKey, jsonStr);
  }
}
