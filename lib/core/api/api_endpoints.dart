import 'package:flutter_provider_architecture/core/config/app_config.dart';

/// Centralized API endpoint definitions for the application.
///
/// All endpoints are relative paths — the base URL is resolved
/// at runtime via [AppConfig.instance.baseUrl].
class ApiEndpoints {
  ApiEndpoints._();

  /// Full base URL resolved from configuration.
  static String get baseUrl => AppConfig.instance.baseUrl;

  // ── Auth Endpoints ──

  /// Authentication login endpoint.
  static const String login = '/login';

  /// Authentication registration endpoint.
  static const String register = '/register';

  /// Forgot password initiation.
  static const String forgotPassword = '/forgot-password';

  /// Reset password completion.
  static const String resetPassword = '/reset-password';

  /// OTP verification.
  static const String verifyOtp = '/verify-otp';

  /// Resend verification OTP.
  static const String resendOtp = '/resend-otp';

  /// Token refresh endpoint.
  static const String refreshToken = '/refresh-token';

  /// User session termination.
  static const String logout = '/logout';

  /// Third-party social login.
  static const String socialLogin = '/social-login';

  // ── User / Profile Endpoints ──

  /// Fetch user profile.
  static const String profile = '/users';

  /// Update user profile details.
  static const String updateProfile = '/users';

  /// Change user password.
  static const String changePassword = '/users/change-password';

  /// Upload user profile avatar.
  static const String uploadAvatar = '/users/avatar';

  /// Delete user account.
  static const String deleteAccount = '/users/delete';

  // ── Books (Sample Endpoint for live API) ──

  /// Live books list endpoint.
  static const String books = '/books';

  /// Helper to build a complete URL from a relative endpoint.
  ///
  /// Returns the concatenated full URL.
  static String buildUrl(String endpoint) => '$baseUrl$endpoint';

  /// Helper to build a paginated endpoint query string.
  ///
  /// Returns the path appended with page and page_size query parameters.
  static String paginated(String endpoint, int page, int pageSize) =>
      '$endpoint?page=$page&per_page=$pageSize';
}
