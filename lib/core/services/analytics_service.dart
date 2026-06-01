import 'package:flutter_provider_architecture/core/utils/app_logger.dart';

/// Abstract class defining analytics contract.
abstract class AnalyticsService {
  /// Track a user action or lifecycle event.
  Future<void> logEvent(String name, {Map<String, dynamic>? parameters});

  /// Track screen view transition.
  Future<void> logScreenView({required String screenName, String? screenClass});

  /// Set unique user identifier.
  Future<void> setUserId(String? userId);

  /// Set user attributes/metadata.
  Future<void> setUserProperty({required String name, required String? value});

  /// Clear all user-specific identifiers (on logout).
  Future<void> clearUser();
}

/// A Console implementation of AnalyticsService for development and debugging.
class ConsoleAnalyticsService implements AnalyticsService {
  @override
  Future<void> logEvent(String name, {Map<String, dynamic>? parameters}) async {
    AppLogger.info('📊 [Analytics] Event: "$name" | Params: $parameters');
  }

  @override
  Future<void> logScreenView({
    required String screenName,
    String? screenClass,
  }) async {
    AppLogger.info(
      '📊 [Analytics] Screen: "$screenName" ${screenClass != null ? "($screenClass)" : ""}',
    );
  }

  @override
  Future<void> setUserId(String? userId) async {
    AppLogger.info('📊 [Analytics] Set UserID: "$userId"');
  }

  @override
  Future<void> setUserProperty({
    required String name,
    required String? value,
  }) async {
    AppLogger.info('📊 [Analytics] Set Property: "$name" = "$value"');
  }

  @override
  Future<void> clearUser() async {
    AppLogger.info('📊 [Analytics] User Cleared');
  }
}
