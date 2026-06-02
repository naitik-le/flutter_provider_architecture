import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';

/// Provider that monitors network connectivity status via stream.
class ConnectivityProvider extends ChangeNotifier {
  ConnectivityProvider() {
    _init();
  }

  final Connectivity _connectivity = Connectivity();
  StreamSubscription<List<ConnectivityResult>>? _subscription;
  Timer? _pollingTimer;

  bool _isConnected = true;
  ConnectivityResult _connectionType = ConnectivityResult.none;

  /// Whether the device has an active network connection.
  bool get isConnected => _isConnected;

  /// Current connection type (wifi, mobile, etc.).
  ConnectivityResult get connectionType => _connectionType;

  Future<void> _init() async {
    // Check initial status.
    final results = await _connectivity.checkConnectivity();
    _updateStatus(results);

    // Listen for changes.
    _subscription = _connectivity.onConnectivityChanged.listen(_updateStatus);
  }

  void _updateStatus(List<ConnectivityResult> results) {
    final result = results.isNotEmpty ? results.first : ConnectivityResult.none;
    final wasConnected = _isConnected;

    _connectionType = result;
    _isConnected = result != ConnectivityResult.none;

    if (wasConnected != _isConnected) {
      notifyListeners();
      if (!_isConnected) {
        _startPolling();
      } else {
        _stopPolling();
      }
    }
  }

  /// Manually set connection status (e.g., when a network request fails or succeeds).
  void setConnected(bool value) {
    // If physically disconnected, we cannot force it to be connected.
    if (value && _connectionType == ConnectivityResult.none) {
      return;
    }
    if (_isConnected != value) {
      _isConnected = value;
      notifyListeners();

      if (!_isConnected) {
        _startPolling();
      } else {
        _stopPolling();
      }
    }
  }

  /// Manually re-check connectivity.
  Future<void> checkConnectivity() async {
    final results = await _connectivity.checkConnectivity();
    _updateStatus(results);
  }

  // ── Background Polling ──

  void _startPolling() {
    _pollingTimer?.cancel();
    _pollingTimer = Timer.periodic(const Duration(seconds: 4), (timer) async {
      if (_isConnected) {
        _pollingTimer?.cancel();
        return;
      }

      // If physically disconnected, don't poll.
      if (_connectionType == ConnectivityResult.none) {
        return;
      }

      final hasInternet = await _hasRealInternet();
      if (hasInternet) {
        _isConnected = true;
        notifyListeners();
        _pollingTimer?.cancel();
      }
    });
  }

  void _stopPolling() {
    _pollingTimer?.cancel();
  }

  Future<bool> _hasRealInternet() async {
    if (kIsWeb) {
      return _connectionType != ConnectivityResult.none;
    }
    try {
      final client = HttpClient();
      client.connectionTimeout = const Duration(seconds: 3);
      // Bypass SSL verification during dev/testing for self-signed certificates
      client.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;

      final request =
          await client.getUrl(Uri.parse('https://wolnelektury.pl/api/books/'));
      final response = await request.close();

      if (response.statusCode == 200) {
        final contentType = response.headers.contentType?.toString() ?? '';
        // If content is HTML, it's still a captive portal login screen
        if (contentType.contains('text/html')) {
          return false;
        }
        return true;
      }
      return false;
    } catch (_) {
      return false;
    }
  }

  @override
  void dispose() {
    _subscription?.cancel();
    _pollingTimer?.cancel();
    super.dispose();
  }
}
