import 'dart:io';
import 'dart:math';
import 'package:dio/dio.dart';
import 'package:flutter_provider_architecture/core/constants/app_constants.dart';
import 'package:flutter_provider_architecture/core/utils/app_logger.dart';

/// Interceptor that retries failed requests with exponential backoff.
///
/// Only retries on network errors and 5xx server errors.
class RetryInterceptor extends Interceptor {
  /// Constructor receiving underlying Dio instance.
  RetryInterceptor({
    required this.dio,
    this.maxRetries = AppConstants.maxRetryAttempts,
    this.retryDelay = AppConstants.retryDelay,
  });

  /// Underlying Dio instance.
  final Dio dio;

  /// Max retry attempts before failing permanently.
  final int maxRetries;

  /// Delay duration between retry attempts.
  final Duration retryDelay;

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final attempt = _getRetryAttempt(err.requestOptions);

    if (_shouldRetry(err) && attempt < maxRetries) {
      final nextAttempt = attempt + 1;
      final delay = retryDelay * pow(2, attempt);

      AppLogger.warning(
        'Retry attempt $nextAttempt/$maxRetries after ${delay.inSeconds}s',
      );

      await Future.delayed(delay);

      try {
        err.requestOptions.extra['retry_attempt'] = nextAttempt;
        final response = await dio.fetch(err.requestOptions);
        handler.resolve(response);
        return;
      } catch (_) {
        // Fall through to next handler on retry failure.
      }
    }

    handler.next(err);
  }

  /// Determine if the error warrants a retry.
  bool _shouldRetry(DioException err) {
    // Retry on connection errors.
    if (err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.receiveTimeout ||
        err.type == DioExceptionType.sendTimeout ||
        err.type == DioExceptionType.connectionError) {
      return true;
    }

    // Retry on socket exceptions.
    if (err.error is SocketException) return true;

    // Retry on 5xx server errors.
    final statusCode = err.response?.statusCode ?? 0;
    if (statusCode >= 500 && statusCode < 600) return true;

    return false;
  }

  /// Get current retry attempt from request extras.
  int _getRetryAttempt(RequestOptions options) {
    return options.extra['retry_attempt'] as int? ?? 0;
  }
}
