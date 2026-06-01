/// Application-wide constants.
class AppConstants {
  AppConstants._();

  // ── Pagination ──
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;

  // ── Timeouts ──
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 30);

  // ── Cache ──
  static const Duration defaultCacheDuration = Duration(hours: 1);
  static const Duration longCacheDuration = Duration(days: 1);
  static const Duration shortCacheDuration = Duration(minutes: 15);

  // ── Retry ──
  static const int maxRetryAttempts = 3;
  static const Duration retryDelay = Duration(seconds: 2);

  // ── UI ──
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Duration snackBarDuration = Duration(seconds: 3);
  static const Duration debounceDelay = Duration(milliseconds: 500);
  static const Duration throttleDelay = Duration(milliseconds: 1000);

  // ── OTP ──
  static const int otpLength = 6;
  static const Duration otpResendCooldown = Duration(seconds: 60);

  // ── Validation ──
  static const int minPasswordLength = 8;
  static const int maxPasswordLength = 32;
  static const int phoneNumberLength = 10;

  // ── App Info ──
  static const String appName = 'Flutter Provider Architecture';
  static const String supportEmail = 'support@example.com';
  static const String privacyPolicyUrl = 'https://example.com/privacy';
  static const String termsOfServiceUrl = 'https://example.com/terms';
}
