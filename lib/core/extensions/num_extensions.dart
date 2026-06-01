import 'package:intl/intl.dart';

/// Convenience extensions on [num].
extension NumExtensions on num {
  /// Format as Indian currency: ₹1,23,456.00
  String get toINR => NumberFormat.currency(
        locale: 'en_IN',
        symbol: '₹',
        decimalDigits: 2,
      ).format(this);

  /// Format as USD: $1,234.56
  String get toUSD => NumberFormat.currency(
        locale: 'en_US',
        symbol: '\$',
        decimalDigits: 2,
      ).format(this);

  /// Format with commas: 1,234,567
  String get formatted => NumberFormat('#,###').format(this);

  /// Compact format: 1.2K, 3.4M, etc.
  String get compact => NumberFormat.compact().format(this);

  /// Format as percentage: 85.5%
  String get toPercentage => '${toStringAsFixed(1)}%';

  /// Ordinal suffix: 1st, 2nd, 3rd, 4th, etc.
  String get ordinal {
    final n = toInt();
    if (n >= 11 && n <= 13) return '${n}th';
    switch (n % 10) {
      case 1:
        return '${n}st';
      case 2:
        return '${n}nd';
      case 3:
        return '${n}rd';
      default:
        return '${n}th';
    }
  }

  /// Convert to Duration (as milliseconds).
  Duration get ms => Duration(milliseconds: toInt());

  /// Convert to Duration (as seconds).
  Duration get seconds => Duration(seconds: toInt());

  /// Convert to Duration (as minutes).
  Duration get minutes => Duration(minutes: toInt());

  /// Clamp between [min] and [max].
  num clampBetween(num min, num max) => clamp(min, max);

  /// Whether within range [min] to [max] (inclusive).
  bool isBetween(num min, num max) => this >= min && this <= max;
}

/// Extensions on [int] for padding.
extension IntExtensions on int {
  /// Pad with leading zeros: 5.padLeft(3) → "005"
  String padLeft(int width) => toString().padLeft(width, '0');

  /// Convert bytes to human-readable: "1.5 MB"
  String get fileSize {
    if (this < 1024) return '$this B';
    if (this < 1024 * 1024) return '${(this / 1024).toStringAsFixed(1)} KB';
    if (this < 1024 * 1024 * 1024) {
      return '${(this / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
    return '${(this / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
  }
}
