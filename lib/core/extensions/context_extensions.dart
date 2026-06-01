import 'package:flutter/material.dart';

/// Convenience extensions on [BuildContext].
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
  bool get isMobile => screenWidth < 600;
  bool get isTablet => screenWidth >= 600 && screenWidth < 1200;
  bool get isDesktop => screenWidth >= 1200;

  // ── Navigation ──
  NavigatorState get navigator => Navigator.of(this);

  void pushNamed(String route, {Object? arguments}) =>
      navigator.pushNamed(route, arguments: arguments);

  void pushReplacementNamed(String route, {Object? arguments}) =>
      navigator.pushReplacementNamed(route, arguments: arguments);

  void pushNamedAndRemoveUntil(String route) =>
      navigator.pushNamedAndRemoveUntil(route, (_) => false);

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

  void showSuccessSnackBar(String message) =>
      showSnackBar(message, backgroundColor: Colors.green.shade700);

  void showErrorSnackBar(String message) =>
      showSnackBar(message, backgroundColor: Colors.red.shade700);

  // ── Focus ──
  void unfocus() => FocusScope.of(this).unfocus();
}
