import 'package:flutter/material.dart';

/// Global application loading state provider.
///
/// Can be used to show/hide full-screen loading overlays or blockers
/// during deep async tasks (e.g. database seeds, heavy exports, etc.)
class LoadingProvider extends ChangeNotifier {
  bool _isLoading = false;
  String? _loadingMessage;

  /// Whether a global loading blocker should be active.
  bool get isLoading => _isLoading;

  /// Optional message to display on the global loader overlay.
  String? get loadingMessage => _loadingMessage;

  /// Shows the global loading overlay.
  void show({String? message}) {
    _isLoading = true;
    _loadingMessage = message;
    notifyListeners();
  }

  /// Hides the global loading overlay.
  void hide() {
    _isLoading = false;
    _loadingMessage = null;
    notifyListeners();
  }
}
