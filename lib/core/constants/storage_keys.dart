/// Keys for SharedPreferences and SecureStorage.
///
/// Centralizing keys prevents typos and makes searching for usage trivial.
class StorageKeys {
  StorageKeys._();

  // ── Auth ──
  static const String accessToken = 'access_token';
  static const String refreshToken = 'refresh_token';
  static const String tokenExpiry = 'token_expiry';
  static const String userId = 'user_id';
  static const String userData = 'user_data';
  static const String isLoggedIn = 'is_logged_in';
  static const String loginTimestamp = 'login_timestamp';

  // ── App Settings ──
  static const String themeMode = 'theme_mode';
  static const String locale = 'locale';
  static const String isFirstLaunch = 'is_first_launch';
  static const String isOnboardingComplete = 'is_onboarding_complete';

  // ── Push Notifications ──
  static const String fcmToken = 'fcm_token';
  static const String notificationsEnabled = 'notifications_enabled';

  // ── Cache ──
  static const String lastSyncTime = 'last_sync_time';
  static const String cacheVersion = 'cache_version';

  // ── Device ──
  static const String deviceId = 'device_id';
  static const String deviceInfo = 'device_info';
}
