import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter_provider_architecture/core/api/api_endpoints.dart';
import 'package:flutter_provider_architecture/core/constants/storage_keys.dart';
import 'package:flutter_provider_architecture/core/storage/secure_storage_service.dart';
import 'package:flutter_provider_architecture/core/utils/app_logger.dart';
import 'package:get_it/get_it.dart';

/// Interceptor that handles automatic token refresh on 401 responses.
///
/// Queues concurrent requests during token refresh to avoid
/// multiple simultaneous refresh calls.
class TokenRefreshInterceptor extends Interceptor {
  /// Constructor receiving underlying Dio instance.
  TokenRefreshInterceptor({required this.dio});

  /// Underlying Dio instance.
  final Dio dio;

  bool _isRefreshing = false;
  final _pendingRequests =
      <({RequestOptions options, ErrorInterceptorHandler handler})>[];

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode != 401) {
      handler.next(err);
      return;
    }

    // Don't retry the refresh endpoint itself.
    if (err.requestOptions.path.contains('refresh-token')) {
      handler.next(err);
      return;
    }

    if (_isRefreshing) {
      // Queue this request until refresh completes.
      _pendingRequests.add((options: err.requestOptions, handler: handler));
      return;
    }

    _isRefreshing = true;

    try {
      final success = await _refreshToken();

      if (success) {
        // Retry the original request.
        final response = await _retryRequest(err.requestOptions);
        handler.resolve(response);

        // Retry all queued requests.
        for (final pending in _pendingRequests) {
          try {
            final response = await _retryRequest(pending.options);
            pending.handler.resolve(response);
          } catch (e) {
            pending.handler.reject(
              DioException(requestOptions: pending.options, error: e),
            );
          }
        }
      } else {
        // Refresh failed — reject all.
        handler.next(err);
        for (final pending in _pendingRequests) {
          pending.handler.next(err);
        }
      }
    } catch (e) {
      AppLogger.error('Token refresh failed: $e');
      handler.next(err);
      for (final pending in _pendingRequests) {
        pending.handler.next(err);
      }
    } finally {
      _isRefreshing = false;
      _pendingRequests.clear();
    }
  }

  /// Attempt to refresh the access token.
  Future<bool> _refreshToken() async {
    try {
      final secureStorage = GetIt.instance<SecureStorageService>();
      final refreshToken = await secureStorage.read(StorageKeys.refreshToken);

      if (refreshToken == null) return false;

      final response = await Dio().post(
        '${ApiEndpoints.baseUrl}${ApiEndpoints.refreshToken}',
        data: {'refresh_token': refreshToken},
      );

      if (response.statusCode == 200 && response.data != null) {
        final data = response.data as Map<String, dynamic>;
        final newAccessToken =
            data['access_token'] as String? ?? data['token'] as String?;
        final newRefreshToken = data['refresh_token'] as String?;

        if (newAccessToken != null) {
          await secureStorage.write(StorageKeys.accessToken, newAccessToken);
          if (newRefreshToken != null) {
            await secureStorage.write(
              StorageKeys.refreshToken,
              newRefreshToken,
            );
          }
          AppLogger.info('Token refreshed successfully');
          return true;
        }
      }
      return false;
    } catch (e) {
      AppLogger.error('Token refresh error: $e');
      return false;
    }
  }

  /// Retry a request with the new token.
  Future<Response> _retryRequest(RequestOptions requestOptions) async {
    final secureStorage = GetIt.instance<SecureStorageService>();
    final newToken = await secureStorage.read(StorageKeys.accessToken);

    requestOptions.headers['Authorization'] = 'Bearer $newToken';
    // Use full URL if the requestOptions path was fully resolved already
    final retryDio = Dio(BaseOptions(baseUrl: dio.options.baseUrl));
    return retryDio.fetch(requestOptions);
  }
}
