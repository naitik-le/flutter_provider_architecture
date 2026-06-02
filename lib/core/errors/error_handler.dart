import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_provider_architecture/core/errors/app_exception.dart'
    show AppException, AuthException, CacheException, NetworkException, ServerException, ValidationException;
import 'package:flutter_provider_architecture/core/errors/failure.dart';

/// Centralized error handler that maps exceptions to user-friendly failures.
class ErrorHandler {
  ErrorHandler._();

  /// Convert any exception into a typed [Failure].
  static Failure handle(dynamic error) {
    if (error is Failure) return error;

    if (error is DioException) return _handleDioError(error);
    if (error is AppException) return _handleAppException(error);
    if (error is SocketException) {
      return const NetworkFailure();
    }
    if (error is FormatException) {
      return ServerFailure(
        message: 'Invalid response format: ${error.message}',
      );
    }

    return UnknownFailure(message: error.toString());
  }

  /// Map DioException to appropriate Failure type.
  static Failure _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const ServerFailure(
          message: 'Connection timed out. Please try again.',
        );

      case DioExceptionType.connectionError:
        return const NetworkFailure();

      case DioExceptionType.badResponse:
        return _handleBadResponse(error.response);

      case DioExceptionType.cancel:
        return const ServerFailure(message: 'Request was cancelled.');

      case DioExceptionType.badCertificate:
        return const NetworkFailure(
          message: 'No internet connection (Secure connection failed).',
        );

      case DioExceptionType.unknown:
        final errStr = error.error?.toString() ?? '';
        final errMessage = error.message ?? '';
        final errFull = error.toString();
        final isTypeCastOrHtml = errStr.contains('subtype') ||
            errStr.contains('type cast') ||
            errMessage.contains('subtype') ||
            errMessage.contains('type cast') ||
            errFull.contains('subtype') ||
            errFull.contains('type cast') ||
            error.response?.data?.toString().contains('<html') == true ||
            error.response?.data?.toString().contains('<HTML') == true;

        if (error.error is SocketException || errStr.contains('HandshakeException') || errStr.contains('CERTIFICATE_VERIFY_FAILED')) {
          return const NetworkFailure(
            message: 'No internet connection (Secure connection failed).',
          );
        }
        if (isTypeCastOrHtml) {
          return const NetworkFailure(
            message: 'No internet connection (Captive portal or intercepted connection).',
          );
        }
        return UnknownFailure(message: error.message ?? 'Unknown error');
    }
  }

  /// Map HTTP status codes to failures.
  static Failure _handleBadResponse(Response? response) {
    final statusCode = response?.statusCode ?? 0;
    final data = response?.data;

    String message = 'Server error occurred.';
    if (data is Map<String, dynamic> && data.containsKey('message')) {
      message = data['message'] as String;
    }

    switch (statusCode) {
      case 400:
        return ValidationFailure(message: message);
      case 401:
        return const AuthFailure(
          message: 'Session expired. Please login again.',
          statusCode: 401,
        );
      case 403:
        return const AuthFailure(message: 'Access forbidden.', statusCode: 403);
      case 404:
        return const ServerFailure(
          message: 'Resource not found.',
          statusCode: 404,
        );
      case 409:
        return ServerFailure(message: 'Conflict: $message', statusCode: 409);
      case 422:
        return ValidationFailure(message: message);
      case 429:
        return const ServerFailure(
          message: 'Too many requests. Please wait.',
          statusCode: 429,
        );
      case >= 500:
        return ServerFailure(
          message: 'Server error. Please try again later.',
          statusCode: statusCode,
        );
      default:
        return ServerFailure(message: message, statusCode: statusCode);
    }
  }

  /// Map an exception to a user-friendly message string.
  static String getMessage(dynamic error) => handle(error).message;

  static Failure _handleAppException(AppException error) {
    if (error is NetworkException) return const NetworkFailure();
    if (error is AuthException) {
      return AuthFailure(message: error.message, statusCode: error.statusCode);
    }
    if (error is ServerException) {
      return ServerFailure(
        message: error.message,
        statusCode: error.statusCode,
      );
    }
    if (error is CacheException) {
      return CacheFailure(message: error.message);
    }
    if (error is ValidationException) {
      return ValidationFailure(message: error.message);
    }
    return UnknownFailure(message: error.message);
  }
}
