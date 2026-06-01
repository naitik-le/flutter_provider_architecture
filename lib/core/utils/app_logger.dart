import 'package:flutter/foundation.dart';
import 'package:flutter_provider_architecture/core/config/app_config.dart';
import 'package:logger/logger.dart';

/// Custom log filter that respects kDebugMode and AppConfig settings.
class _AppLogFilter extends LogFilter {
  @override
  bool shouldLog(LogEvent event) {
    // Only log if in debug mode or if logging is explicitly enabled in config.
    return kDebugMode || AppConfig.instance.enableLogging;
  }
}

/// Leveled logger for the application using the standard 'logger' package.
///
/// Wraps the 'logger' package while maintaining backward compatibility
/// with existing custom logger methods across the codebase.
class AppLogger {
  AppLogger._();

  static final Logger _logger = Logger(
    filter: _AppLogFilter(),
    printer: PrettyPrinter(
      methodCount: 0, // Number of method calls to be displayed
      errorMethodCount: 8, // Number of method calls if stacktrace is provided
      lineLength: 80, // Width of the output
      colors: true, // Colorful log messages
      printEmojis: true, // Print an emoji for each log message
      dateTimeFormat: DateTimeFormat.none, // Disable timestamp
    ),
  );

  /// Log debug message (verbose).
  static void debug(String message, {String? tag}) {
    _logger.d('${tag != null ? '[$tag] ' : ''}$message');
  }

  /// Log info message.
  static void info(String message, {String? tag}) {
    _logger.i('${tag != null ? '[$tag] ' : ''}$message');
  }

  /// Log warning message.
  static void warning(String message, {String? tag}) {
    _logger.w('${tag != null ? '[$tag] ' : ''}$message');
  }

  /// Log error message with optional error and stack trace.
  static void error(
    String message, {
    dynamic error,
    StackTrace? stackTrace,
    String? tag,
  }) {
    _logger.e(
      '${tag != null ? '[$tag] ' : ''}$message',
      error: error,
      stackTrace: stackTrace,
    );
  }

  /// Log API request.
  static void api(String method, String url, {dynamic body}) {
    _logger.i('[API] 🌐 $method $url${body != null ? '\nBody: $body' : ''}');
  }

  /// Log navigation event.
  static void navigation(String route) {
    _logger.i('[NAV] 🧭 Navigating to: $route');
  }
}
