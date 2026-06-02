import 'package:dio/dio.dart';

/// Base custom exception for API errors.
abstract class NetworkException implements Exception {
  /// Base constructor.
  const NetworkException({required this.message, this.statusCode});

  /// User-friendly error message.
  final String message;

  /// Optional HTTP response status code.
  final int? statusCode;

  @override
  String toString() => message;
}

/// Thrown when connection to server fails or times out.
class ConnectionException extends NetworkException {
  /// Constructor.
  const ConnectionException({
    super.message =
        'Connection timeout. Please check your internet connectivity.',
    super.statusCode,
  });
}

/// Thrown when the server returns a 401 Unauthorized status.
class UnauthorizedException extends NetworkException {
  /// Constructor.
  const UnauthorizedException({
    super.message = 'Session expired. Please log in again.',
    super.statusCode = 401,
  });
}

/// Thrown when the server returns a 403 Forbidden status.
class ForbiddenException extends NetworkException {
  /// Constructor.
  const ForbiddenException({
    super.message = 'You do not have permission to access this resource.',
    super.statusCode = 403,
  });
}

/// Thrown when the server returns a 404 Not Found status.
class NotFoundException extends NetworkException {
  /// Constructor.
  const NotFoundException({
    super.message = 'Requested resource not found.',
    super.statusCode = 404,
  });
}

/// Thrown when the user is rate limited (429).
class RateLimitException extends NetworkException {
  /// Constructor.
  const RateLimitException({
    super.message = 'Too many requests. Please try again later.',
    super.statusCode = 429,
  });
}

/// Thrown when a 5xx Server Error occurs.
class ServerException extends NetworkException {
  /// Constructor.
  const ServerException({
    super.message = 'Internal server error occurred. Please try again later.',
    super.statusCode = 500,
  });
}

/// Thrown when client side validations or input errors (400 Bad Request) occur.
class BadRequestException extends NetworkException {
  /// Constructor.
  const BadRequestException({
    super.message = 'Bad request. Please verify your inputs.',
    super.statusCode = 400,
  });
}

/// Thrown for any other unexpected status code or response format issues.
class UnexpectedNetworkException extends NetworkException {
  /// Constructor.
  const UnexpectedNetworkException({
    super.message = 'An unexpected network error occurred.',
    super.statusCode,
  });
}

/// Utility handler to map standard Dio errors to custom [NetworkException] classes.
class NetworkExceptionHandler {
  NetworkExceptionHandler._();

  /// Maps a dynamic error/exception (typically [DioException]) to a [NetworkException].
  static NetworkException handle(dynamic error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          return const ConnectionException();
        case DioExceptionType.badResponse:
          final statusCode = error.response?.statusCode;
          final dynamic data = error.response?.data;
          String? customMsg;
          if (data is Map<String, dynamic>) {
            customMsg = data['error'] as String? ?? data['message'] as String?;
          }
          switch (statusCode) {
            case 400:
              return BadRequestException(
                message: customMsg ?? 'Bad request. Please verify inputs.',
                statusCode: statusCode,
              );
            case 401:
              return UnauthorizedException(
                message: customMsg ?? 'Session expired. Please log in again.',
                statusCode: statusCode,
              );
            case 403:
              return ForbiddenException(
                message: customMsg ?? 'Access denied.',
                statusCode: statusCode,
              );
            case 404:
              return NotFoundException(
                message: customMsg ?? 'Resource not found.',
                statusCode: statusCode,
              );
            case 429:
              return RateLimitException(
                message: customMsg ?? 'Too many requests.',
                statusCode: statusCode,
              );
            default:
              if (statusCode != null && statusCode >= 500) {
                return ServerException(
                  message: customMsg ?? 'Server error.',
                  statusCode: statusCode,
                );
              }
              return UnexpectedNetworkException(
                message: customMsg ?? 'Error $statusCode occurred.',
                statusCode: statusCode,
              );
          }
        case DioExceptionType.cancel:
          return const UnexpectedNetworkException(
            message: 'Request was cancelled.',
          );
        case DioExceptionType.connectionError:
          return const ConnectionException(message: 'No internet connection.');
        case DioExceptionType.badCertificate:
          return const ConnectionException(
            message: 'No internet connection (Secure connection failed).',
          );
        default:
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

          if (errStr.contains('HandshakeException') ||
              errStr.contains('CERTIFICATE_VERIFY_FAILED')) {
            return const ConnectionException(
              message: 'No internet connection (Secure connection failed).',
            );
          }
          if (isTypeCastOrHtml) {
            return const ConnectionException(
              message: 'No internet connection (Captive portal or intercepted connection).',
            );
          }
          return const UnexpectedNetworkException();
      }
    } else if (error is NetworkException) {
      return error;
    }
    return UnexpectedNetworkException(message: error.toString());
  }
}
