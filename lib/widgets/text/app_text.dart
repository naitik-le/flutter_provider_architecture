import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/core/theme/app_colors.dart';

/// Standardized typography classes for the application.
class AppText extends StatelessWidget {
  /// Base constructor.
  const AppText(
    this.text, {
    super.key,
    this.style,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
  });

  /// Premium heading constructor.
  factory AppText.heading1(
    String text, {
    Color? color,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
  }) =>
      AppText(
        text,
        color: color,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
        style: const TextStyle(
          fontSize: 28.0,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.5,
        ),
      );

  /// Standard screen titles constructor.
  factory AppText.heading2(
    String text, {
    Color? color,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
  }) =>
      AppText(
        text,
        color: color,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
        style: const TextStyle(
          fontSize: 22.0,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
      );

  /// Sub-headings/cards titles constructor.
  factory AppText.subheading(
    String text, {
    Color? color,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
  }) =>
      AppText(
        text,
        color: color,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
        style: const TextStyle(
          fontSize: 16.0,
          fontWeight: FontWeight.w600,
        ),
      );

  /// Standard body content constructor.
  factory AppText.body(
    String text, {
    Color? color,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
  }) =>
      AppText(
        text,
        color: color ?? AppColors.textSecondary,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
        style: const TextStyle(
          fontSize: 14.0,
          fontWeight: FontWeight.w400,
          height: 1.4,
        ),
      );

  /// Small captions/timestamps constructor.
  factory AppText.caption(
    String text, {
    Color? color,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
  }) =>
      AppText(
        text,
        color: color ?? AppColors.textTertiary,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
        style: const TextStyle(
          fontSize: 12.0,
          fontWeight: FontWeight.w500,
        ),
      );

  /// Text content.
  final String text;

  /// Custom text style.
  final TextStyle? style;

  /// Text color.
  final Color? color;

  /// Text alignment.
  final TextAlign? textAlign;

  /// Max lines before truncation.
  final int? maxLines;

  /// Text overflow handling.
  final TextOverflow? overflow;

  @override
  Widget build(BuildContext context) {
    final effectiveStyle = (style ?? const TextStyle()).copyWith(
      color: color ?? AppColors.textPrimary,
    );

    return Text(
      text,
      style: effectiveStyle,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}
