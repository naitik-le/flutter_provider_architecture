import 'dart:async';
import 'package:flutter_provider_architecture/core/utils/app_logger.dart';

/// Service to handle app deep links and universal links.
class DeepLinkService {
  final StreamController<Uri> _linkStreamController =
      StreamController<Uri>.broadcast();

  Stream<Uri> get onLinkReceived => _linkStreamController.stream;

  /// Initialize and parse initial deep links.
  Future<void> initialize() async {
    // Under actual app, you would use:
    // 1. uni_links package (or similar) to fetch getInitialUri()
    // 2. Listen to uriLinkStream
    // We'll write a clean stub implementation that can be hooked up.

    AppLogger.info('DeepLinkService initialized');
  }

  /// Manually dispatch a link for testing or custom handling.
  void handleUri(Uri uri) {
    AppLogger.info('Received deep link: $uri');
    _linkStreamController.add(uri);

    // Parse query params and navigate
    final path = uri.path;
    final params = uri.queryParameters;

    AppLogger.info('Deep Link path: $path, params: $params');
  }

  /// Clean up streams.
  void dispose() {
    _linkStreamController.close();
  }
}
