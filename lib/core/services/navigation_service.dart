import 'package:flutter/material.dart';

/// Service that allows context-less navigation throughout the app.
class NavigationService {
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  /// Navigate to a named route.
  Future<T?>? navigateTo<T extends Object?>(
    String routeName, {
    Object? arguments,
  }) {
    return navigatorKey.currentState
        ?.pushNamed<T>(routeName, arguments: arguments);
  }

  /// Replace current route with a named route.
  Future<T?>? navigateToReplacement<T extends Object?, TO extends Object?>(
    String routeName, {
    Object? arguments,
    TO? result,
  }) {
    return navigatorKey.currentState?.pushReplacementNamed<T, TO>(
      routeName,
      arguments: arguments,
      result: result,
    );
  }

  /// Navigate to a named route and clear the navigation stack.
  Future<T?>? navigateToAndRemoveUntil<T extends Object?>(
    String routeName, {
    Object? arguments,
    bool Function(Route<dynamic>)? predicate,
  }) {
    return navigatorKey.currentState?.pushNamedAndRemoveUntil<T>(
      routeName,
      predicate ?? (route) => false,
      arguments: arguments,
    );
  }

  /// Go back one level.
  void goBack<T extends Object?>([T? result]) {
    return navigatorKey.currentState?.pop<T>(result);
  }

  /// Go back until a predicate is satisfied.
  void goBackUntil(bool Function(Route<dynamic>) predicate) {
    return navigatorKey.currentState?.popUntil(predicate);
  }

  /// Check if we can go back.
  bool canGoBack() {
    return navigatorKey.currentState?.canPop() ?? false;
  }
}
