/// Runtime feature flags for controlled feature rollout.
///
/// These can be loaded from a remote source (e.g., Firebase Remote Config)
/// or toggled per environment.
class FeatureFlags {
  FeatureFlags._internal();

  static final FeatureFlags _instance = FeatureFlags._internal();
  static FeatureFlags get instance => _instance;

  /// Whether biometric login is enabled.
  bool enableBiometricLogin = false;

  /// Whether push notifications are enabled.
  bool enablePushNotifications = true;

  /// Whether offline mode is enabled.
  bool enableOfflineMode = true;

  /// Whether social login is enabled.
  bool enableSocialLogin = false;

  /// Whether dark mode is available.
  bool enableDarkMode = true;

  /// Whether in-app analytics are enabled.
  bool enableAnalytics = false;

  /// Whether deep linking is enabled.
  bool enableDeepLinking = false;

  /// Update flags from a remote configuration map.
  void updateFromRemote(Map<String, dynamic> config) {
    enableBiometricLogin =
        config['enable_biometric_login'] as bool? ?? enableBiometricLogin;
    enablePushNotifications =
        config['enable_push_notifications'] as bool? ?? enablePushNotifications;
    enableOfflineMode =
        config['enable_offline_mode'] as bool? ?? enableOfflineMode;
    enableSocialLogin =
        config['enable_social_login'] as bool? ?? enableSocialLogin;
    enableDarkMode = config['enable_dark_mode'] as bool? ?? enableDarkMode;
    enableAnalytics = config['enable_analytics'] as bool? ?? enableAnalytics;
    enableDeepLinking =
        config['enable_deep_linking'] as bool? ?? enableDeepLinking;
  }
}
