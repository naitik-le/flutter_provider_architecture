import 'package:flutter_provider_architecture/core/utils/app_logger.dart';

/// Abstract class defining error and crash reporting contracts.
abstract class CrashReportingService {
  /// Record a caught error/exception.
  Future<void> recordError(
    dynamic exception,
    StackTrace? stack, {
    dynamic reason,
    bool fatal = false,
  });

  /// Log custom breadcrumbs leading up to a crash.
  Future<void> log(String message);

  /// Set user ID to associate with subsequent crash logs.
  Future<void> setUserId(String userId);
}

/// A Console implementation of CrashReportingService for development.
class ConsoleCrashReportingService implements CrashReportingService {
  @override
  Future<void> recordError(
    dynamic exception,
    StackTrace? stack, {
    dynamic reason,
    bool fatal = false,
  }) async {
    final severity = fatal ? '🔥 [CRITICAL CRASH]' : '⚠️ [NON-FATAL ERROR]';
    AppLogger.error(
      '$severity Reason: $reason',
      error: exception,
      stackTrace: stack,
    );
  }

  @override
  Future<void> log(String message) async {
    AppLogger.info('📝 [Breadcrumb] $message');
  }

  @override
  Future<void> setUserId(String userId) async {
    AppLogger.info('📝 [CrashReporting] Linked to UserID: "$userId"');
  }
}
