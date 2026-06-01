import 'package:intl/intl.dart';

/// Reusable utility helper for DateTime formatting, parsing, and relative styling.
class DateTimeHelper {
  DateTimeHelper._();

  /// Standard formats
  static const String yyyyMMdd = 'yyyy-MM-dd';
  static const String ddMMyyyy = 'dd/MM/yyyy';
  static const String readableDate = 'dd MMM yyyy';
  static const String fullReadable = 'dd MMM yyyy, hh:mm a';
  static const String timeOnly = 'hh:mm a';

  /// Format a DateTime to a custom string representation.
  static String format(
    DateTime date, {
    String format = readableDate,
    String locale = 'en',
  }) {
    return DateFormat(format, locale).format(date);
  }

  /// Format an ISO date string to a custom string representation.
  static String formatString(
    String dateStr, {
    String format = readableDate,
    String locale = 'en',
  }) {
    try {
      final parsed = DateTime.parse(dateStr);
      return DateTimeHelper.format(parsed, format: format, locale: locale);
    } catch (_) {
      return dateStr;
    }
  }

  /// Parse a string into a DateTime, returning null if invalid.
  static DateTime? parse(String dateStr) {
    try {
      return DateTime.parse(dateStr);
    } catch (_) {
      return null;
    }
  }

  /// Calculate relative elapsed time representation (e.g., "5 mins ago", "yesterday").
  static String getRelativeTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inSeconds < 60) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return format(dateTime, format: readableDate);
    }
  }
}
