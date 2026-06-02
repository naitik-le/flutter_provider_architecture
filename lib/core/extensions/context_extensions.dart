import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/core/utils/responsive_helper.dart';

/// Convenience extensions on [BuildContext] for dynamic responsive and styling actions.
extension ContextExtensions on BuildContext {
  // ── Theme ──
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => theme.textTheme;
  ColorScheme get colorScheme => theme.colorScheme;
  bool get isDarkMode => theme.brightness == Brightness.dark;

  // ── Media Query ──
  MediaQueryData get mediaQuery => MediaQuery.of(this);
  Size get screenSize => mediaQuery.size;
  double get screenWidth => screenSize.width;
  double get screenHeight => screenSize.height;
  double get statusBarHeight => mediaQuery.padding.top;
  double get bottomPadding => mediaQuery.padding.bottom;
  EdgeInsets get viewInsets => mediaQuery.viewInsets;
  bool get isKeyboardVisible => viewInsets.bottom > 0;

  // ── Responsive Breakpoints ──
  bool get isMobile => screenWidth < ResponsiveHelper.mobileBreakPoint;
  bool get isTablet => screenWidth >= ResponsiveHelper.mobileBreakPoint && screenWidth < ResponsiveHelper.tabletBreakPoint;
  bool get isDesktop => screenWidth >= ResponsiveHelper.tabletBreakPoint;

  /// Dynamic responsive value selector based on the active viewport.
  T responsive<T>(
    T mobile, {
    T? tablet,
    T? desktop,
  }) {
    if (isDesktop && desktop != null) return desktop;
    if (isTablet && tablet != null) return tablet;
    return mobile;
  }

  // ── Navigation ──
  NavigatorState get navigator => Navigator.of(this);

  void pushNamed(String route, {Object? arguments}) => navigator.pushNamed(route, arguments: arguments);

  void pushReplacementNamed(String route, {Object? arguments}) => navigator.pushReplacementNamed(route, arguments: arguments);

  void pushNamedAndRemoveUntil(String route) => navigator.pushNamedAndRemoveUntil(route, (_) => false);

  void pop<T>([T? result]) => navigator.pop(result);

  bool get canPop => navigator.canPop();

  // ── Snackbar ──
  void showSnackBar(
    String message, {
    Duration duration = const Duration(seconds: 3),
    SnackBarAction? action,
    Color? backgroundColor,
  }) {
    ScaffoldMessenger.of(this).hideCurrentSnackBar();
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: duration,
        action: action,
        backgroundColor: backgroundColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  void showSuccessSnackBar(String message) => showSnackBar(message, backgroundColor: Colors.green.shade700);

  void showErrorSnackBar(String message) => showSnackBar(message, backgroundColor: Colors.red.shade700);

  // ── Focus ──
  void unfocus() => FocusScope.of(this).unfocus();
}

/// Dynamic layout scaling extensions on [num] to automatically adapt direct sizing,
/// text scales, and bounding measurements to current viewport constraints.
extension ResponsiveNumExtension on num {
  /// Adapts dynamic layout width relative to mockup baseline width (375.0).
  double w(BuildContext context) => this * (context.screenWidth / 375.0);

  /// Adapts dynamic layout height relative to mockup baseline height (812.0).
  double h(BuildContext context) => this * (context.screenHeight / 812.0);

  /// Adapts font size or bounding box size relative to screen width, clamped to prevent extreme scaling.
  double sp(BuildContext context) {
    final double scale = context.screenWidth / 375.0;
    return this * (scale > 1.25 ? 1.25 : scale);
  }
}
