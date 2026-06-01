import 'package:flutter/material.dart';

/// Reusable premium typography component.
class CustomText extends StatelessWidget {
  /// Constructor.
  const CustomText(
    this.text, {
    super.key,
    this.style,
    this.color,
    this.fontSize,
    this.fontWeight,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.height,
  });

  /// The text content.
  final String text;

  /// Custom style.
  final TextStyle? style;

  /// Text color.
  final Color? color;

  /// Font size.
  final double? fontSize;

  /// Font weight.
  final FontWeight? fontWeight;

  /// Alignment.
  final TextAlign? textAlign;

  /// Max lines before truncation.
  final int? maxLines;

  /// Overflow style.
  final TextOverflow? overflow;

  /// Line height.
  final double? height;

  @override
  Widget build(BuildContext context) {
    final textStyle = (style ?? const TextStyle()).copyWith(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      height: height,
    );

    return Text(
      text,
      style: textStyle,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}
