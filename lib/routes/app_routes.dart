/// Centralized static route name constants.
class Routes {
  Routes._();

  // ── Auth Route Constants ──

  /// Root/splash route path.
  static const String splash = '/splash';

  /// Login screen route path.
  static const String login = '/login';

  /// Register screen route path.
  static const String register = '/register';

  /// Forgot password initiation.
  static const String forgotPassword = '/forgot-password';

  /// Verification screen for email/phone OTP confirmation.
  static const String otpVerification = '/otp-verification';

  // ── Main Shell Route Constants ──

  /// Primary dashboard grid screen.
  static const String dashboard = '/dashboard';

  /// Profile view screen.
  static const String profile = '/profile';

  /// Edit Profile form screen.
  static const String editProfile = '/edit-profile';

  /// System settings and dark-mode toggling screen.
  static const String settings = '/settings';

  /// Detailed reading view screen.
  static const String bookReader = '/book-reader';
}
