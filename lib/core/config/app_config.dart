/// Environment configuration for the application.
///
/// Defines available environments and their associated settings.
enum Environment {
  /// Development environment — local APIs, verbose logging.
  dev,

  /// Staging environment — staging APIs, moderate logging.
  staging,

  /// Production environment — production APIs, minimal logging.
  prod,
}

/// Centralized application configuration.
///
/// Initialized once at startup based on the selected [Environment].
/// Access anywhere via the singleton: `AppConfig.instance`.
class AppConfig {
  AppConfig._internal();

  static final AppConfig _instance = AppConfig._internal();
  static AppConfig get instance => _instance;

  late Environment environment;
  late String appName;
  late String baseUrl;
  late String apiKey;
  late bool enableLogging;
  late bool enableCrashReporting;
  late bool enableAnalytics;

  /// Initialize the app configuration for the given [environment].
  static void init({
    required Environment environment,
    required String appName,
    required String baseUrl,
    String apiKey = '',
  }) {
    _instance.environment = environment;
    _instance.appName = appName;
    _instance.baseUrl = baseUrl;
    _instance.apiKey = apiKey;

    switch (environment) {
      case Environment.dev:
        _instance.enableLogging = true;
        _instance.enableCrashReporting = false;
        _instance.enableAnalytics = false;
      case Environment.staging:
        _instance.enableLogging = true;
        _instance.enableCrashReporting = true;
        _instance.enableAnalytics = false;
      case Environment.prod:
        _instance.enableLogging = false;
        _instance.enableCrashReporting = true;
        _instance.enableAnalytics = true;
    }
  }

  /// Whether we are running in development mode.
  bool get isDev => environment == Environment.dev;

  /// Whether we are running in production mode.
  bool get isProd => environment == Environment.prod;

  /// Whether we are running in staging mode.
  bool get isStaging => environment == Environment.staging;
}
