import 'package:flutter_provider_architecture/core/config/app_config.dart';

/// Centralized API endpoint definitions.
///
/// All endpoints are relative paths — the base URL is resolved
/// at runtime via [AppConfig.instance.baseUrl].
class ApiEndpoints {
  ApiEndpoints._();

  /// Full base URL from config.
  static String get baseUrl => AppConfig.instance.baseUrl;

  // ── Auth ──
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String forgotPassword = '/auth/forgot-password';
  static const String resetPassword = '/auth/reset-password';
  static const String verifyOtp = '/auth/verify-otp';
  static const String resendOtp = '/auth/resend-otp';
  static const String refreshToken = '/auth/refresh-token';
  static const String logout = '/auth/logout';
  static const String socialLogin = '/auth/social-login';

  // ── User / Profile ──
  static const String profile = '/user/profile';
  static const String updateProfile = '/user/profile/update';
  static const String changePassword = '/user/change-password';
  static const String uploadAvatar = '/user/avatar';
  static const String deleteAccount = '/user/delete';

  // ── Dashboard ──
  static const String dashboard = '/dashboard';
  static const String dashboardStats = '/dashboard/stats';
  static const String recentActivity = '/dashboard/recent-activity';

  // ── Notifications ──
  static const String notifications = '/notifications';
  static const String markNotificationRead = '/notifications/read';
  static const String registerFcmToken = '/notifications/register-token';

  // ── Common ──
  static const String appConfig = '/config';
  static const String appVersion = '/config/version';

  /// Helper to build full URL from endpoint.
  static String buildUrl(String endpoint) => '$baseUrl$endpoint';

  /// Helper for paginated endpoints.
  static String paginated(String endpoint, int page, int pageSize) =>
      '$endpoint?page=$page&page_size=$pageSize';
}
