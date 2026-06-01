import 'package:flutter/material.dart';

/// Reusable utility helper for responsive layout dimensions.
class ResponsiveHelper {
  ResponsiveHelper._();

  /// Standard screen width breakpoints.
  static const double mobileBreakPoint = 600.0;

  /// Tablet breakpoint.
  static const double tabletBreakPoint = 1200.0;

  /// Check if screen width is mobile scale (< 600).
  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < mobileBreakPoint;
  }

  /// Check if screen width is tablet scale (>= 600 and < 1200).
  static bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= mobileBreakPoint && width < tabletBreakPoint;
  }

  /// Check if screen width is desktop scale (>= 1200).
  static bool isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= tabletBreakPoint;
  }

  /// Adapts dynamic spacing values depending on the viewport size.
  static double selectForWidth<T>({
    required BuildContext context,
    required double mobileValue,
    required double tabletValue,
    required double desktopValue,
  }) {
    final width = MediaQuery.of(context).size.width;
    if (width >= tabletBreakPoint) return desktopValue;
    if (width >= mobileBreakPoint) return tabletValue;
    return mobileValue;
  }
}
