import 'package:flutter/material.dart';

/// Reusable utility helper for responsive layout dimensions.
class ResponsiveHelper {
  ResponsiveHelper._();

  /// Standard screen width breakpoints.
  static const double mobileBreakPoint = 600.0;

  /// Tablet breakpoint.
  static const double tabletBreakPoint = 1200.0;

  /// Adapts dynamic values depending on the viewport size.
  static T selectForWidth<T>({
    required BuildContext context,
    required T mobileValue,
    required T tabletValue,
    required T desktopValue,
  }) {
    final width = MediaQuery.of(context).size.width;
    if (width >= tabletBreakPoint) return desktopValue;
    if (width >= mobileBreakPoint) return tabletValue;
    return mobileValue;
  }
}
