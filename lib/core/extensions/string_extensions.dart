/// Convenience extensions on [String].
extension StringExtensions on String {
  /// Capitalize the first letter.
  String get capitalize =>
      isEmpty ? this : '${this[0].toUpperCase()}${substring(1)}';

  /// Capitalize each word.
  String get titleCase => split(' ').map((word) => word.capitalize).join(' ');

  /// Whether this is a valid email.
  bool get isValidEmail => RegExp(
        r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
      ).hasMatch(this);

  /// Whether this is a valid phone number (10 digits).
  bool get isValidPhone => RegExp(r'^[0-9]{10}$').hasMatch(this);

  /// Whether this is a valid URL.
  bool get isValidUrl => Uri.tryParse(this)?.hasScheme ?? false;

  /// Remove all whitespace.
  String get removeWhitespace => replaceAll(RegExp(r'\s+'), '');

  /// Truncate to [maxLength] with ellipsis.
  String truncate(int maxLength, {String ellipsis = '...'}) {
    if (length <= maxLength) return this;
    return '${substring(0, maxLength - ellipsis.length)}$ellipsis';
  }

  /// Get initials (first letter of each word, up to 2).
  String get initials {
    final words = trim().split(RegExp(r'\s+'));
    if (words.isEmpty) return '';
    if (words.length == 1) return words[0][0].toUpperCase();
    return '${words[0][0]}${words[1][0]}'.toUpperCase();
  }

  /// Convert to a URL-friendly slug.
  String get toSlug => toLowerCase()
      .replaceAll(RegExp(r'[^a-z0-9\s-]'), '')
      .replaceAll(RegExp(r'\s+'), '-');

  /// Whether string contains only digits.
  bool get isNumeric => RegExp(r'^[0-9]+$').hasMatch(this);

  /// Mask string leaving last [visibleCount] chars.
  String mask({int visibleCount = 4, String maskChar = '*'}) {
    if (length <= visibleCount) return this;
    return maskChar * (length - visibleCount) +
        substring(length - visibleCount);
  }

  /// Convert to nullable int.
  int? get toIntOrNull => int.tryParse(this);

  /// Convert to nullable double.
  double? get toDoubleOrNull => double.tryParse(this);
}

/// Extensions on nullable [String].
extension NullableStringExtensions on String? {
  /// Whether the string is null or empty.
  bool get isNullOrEmpty => this == null || this!.isEmpty;

  /// Whether the string is not null and not empty.
  bool get isNotNullOrEmpty => !isNullOrEmpty;

  /// Returns [this] if not null/empty, otherwise [fallback].
  String orDefault([String fallback = '']) => isNullOrEmpty ? fallback : this!;
}
