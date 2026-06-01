/// Base exception hierarchy for the application.
///
/// All custom exceptions extend [AppException] to enable
/// unified error handling across the app.
class AppException implements Exception {
  const AppException({
    required this.message,
    this.statusCode,
    this.prefix = '',
  });

  final String message;
  final int? statusCode;
  final String prefix;

  @override
  String toString() => '$prefix$message';
}

/// Thrown when a network request fails (timeout, no connection, etc.).
class NetworkException extends AppException {
  const NetworkException({required super.message})
      : super(prefix: 'Network Error: ');
}

/// Thrown when the server returns an error response (4xx, 5xx).
class ServerException extends AppException {
  const ServerException({required super.message, super.statusCode})
      : super(prefix: 'Server Error: ');
}

/// Thrown when local cache/database operations fail.
class CacheException extends AppException {
  const CacheException({required super.message})
      : super(prefix: 'Cache Error: ');
}

/// Thrown when authentication fails (expired token, unauthorized).
class AuthException extends AppException {
  const AuthException({required super.message, super.statusCode})
      : super(prefix: 'Auth Error: ');
}

/// Thrown when input validation fails.
class ValidationException extends AppException {
  const ValidationException({required super.message})
      : super(prefix: 'Validation Error: ');

  final Map<String, List<String>>? fieldErrors = null;
}

/// Thrown when a requested resource is not found.
class NotFoundException extends AppException {
  const NotFoundException({required super.message})
      : super(prefix: 'Not Found: ', statusCode: 404);
}

/// Thrown when the user is rate-limited.
class RateLimitException extends AppException {
  const RateLimitException({
    super.message = 'Too many requests. Please try again later.',
  }) : super(prefix: 'Rate Limit: ', statusCode: 429);
}

/// Thrown when an operation times out.
class TimeoutException extends AppException {
  const TimeoutException({
    super.message = 'The request timed out. Please try again.',
  }) : super(prefix: 'Timeout: ');
}

/// Thrown for unexpected / unhandled errors.
class UnexpectedException extends AppException {
  const UnexpectedException({
    super.message = 'An unexpected error occurred.',
  }) : super(prefix: 'Unexpected: ');
}
