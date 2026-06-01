import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';

/// Provider that monitors network connectivity status via stream.
class ConnectivityProvider extends ChangeNotifier {
  ConnectivityProvider() {
    _init();
  }

  final Connectivity _connectivity = Connectivity();
  StreamSubscription<List<ConnectivityResult>>? _subscription;

  bool _isConnected = true;
  ConnectivityResult _connectionType = ConnectivityResult.none;

  /// Whether the device has an active network connection.
  bool get isConnected => _isConnected;

  /// Current connection type (wifi, mobile, etc.).
  ConnectivityResult get connectionType => _connectionType;

  Future<void> _init() async {
    // Check initial status.
    final results = await _connectivity.checkConnectivity();
    _updateStatus(results);

    // Listen for changes.
    _subscription = _connectivity.onConnectivityChanged.listen(_updateStatus);
  }

  void _updateStatus(List<ConnectivityResult> results) {
    final result = results.isNotEmpty ? results.first : ConnectivityResult.none;
    final wasConnected = _isConnected;

    _connectionType = result;
    _isConnected = result != ConnectivityResult.none;

    if (wasConnected != _isConnected) {
      notifyListeners();
    }
  }

  /// Manually re-check connectivity.
  Future<void> checkConnectivity() async {
    final results = await _connectivity.checkConnectivity();
    _updateStatus(results);
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}
