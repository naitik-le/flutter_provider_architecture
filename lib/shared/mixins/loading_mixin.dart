import 'package:flutter/material.dart';

/// Mixin for ChangeNotifiers to simplify loading state flags.
mixin LoadingMixin on ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  /// Update loading state and notify listeners.
  void setLoading(bool loading) {
    if (_isLoading == loading) return;
    _isLoading = loading;
    notifyListeners();
  }
}
