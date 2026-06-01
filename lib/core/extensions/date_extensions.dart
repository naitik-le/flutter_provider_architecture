import 'package:intl/intl.dart';

/// Convenience extensions on [DateTime].
extension DateExtensions on DateTime {
  /// Format: "Jan 15, 2025"
  String get formatted => DateFormat.yMMMd().format(this);

  /// Format: "15 Jan 2025, 10:30 AM"
  String get formattedWithTime =>
      DateFormat('dd MMM yyyy, hh:mm a').format(this);

  /// Format: "10:30 AM"
  String get timeFormatted => DateFormat.jm().format(this);

  /// Format: "2025-01-15"
  String get iso8601Date => DateFormat('yyyy-MM-dd').format(this);

  /// Format: "15/01/2025"
  String get ddMMyyyy => DateFormat('dd/MM/yyyy').format(this);

  /// Custom format.
  String format(String pattern) => DateFormat(pattern).format(this);

  /// Relative time: "just now", "5 min ago", "2 hours ago", etc.
  String get timeAgo {
    final now = DateTime.now();
    final diff = now.difference(this);

    if (diff.inSeconds < 60) return 'just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes} min ago';
    if (diff.inHours < 24) return '${diff.inHours} hours ago';
    if (diff.inDays < 7) return '${diff.inDays} days ago';
    if (diff.inDays < 30) return '${(diff.inDays / 7).floor()} weeks ago';
    if (diff.inDays < 365) return '${(diff.inDays / 30).floor()} months ago';
    return '${(diff.inDays / 365).floor()} years ago';
  }

  /// Whether this date is today.
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  /// Whether this date is yesterday.
  bool get isYesterday {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return year == yesterday.year &&
        month == yesterday.month &&
        day == yesterday.day;
  }

  /// Whether this date is tomorrow.
  bool get isTomorrow {
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    return year == tomorrow.year &&
        month == tomorrow.month &&
        day == tomorrow.day;
  }

  /// Date-only (strips time).
  DateTime get dateOnly => DateTime(year, month, day);

  /// Start of current month.
  DateTime get startOfMonth => DateTime(year, month);

  /// End of current month.
  DateTime get endOfMonth => DateTime(year, month + 1, 0, 23, 59, 59);

  /// Whether in the past.
  bool get isPast => isBefore(DateTime.now());

  /// Whether in the future.
  bool get isFuture => isAfter(DateTime.now());

  /// Difference in days from now.
  int get daysFromNow => DateTime.now().difference(this).inDays;

  /// Smart label: "Today", "Yesterday", or formatted date.
  String get smartLabel {
    if (isToday) return 'Today';
    if (isYesterday) return 'Yesterday';
    if (isTomorrow) return 'Tomorrow';
    return formatted;
  }
}
