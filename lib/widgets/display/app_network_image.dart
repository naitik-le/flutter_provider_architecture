import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/widgets/display/image_loader_stub.dart'
    if (dart.library.html) 'package:flutter_provider_architecture/widgets/display/image_loader_web.dart'
    if (dart.library.io) 'package:flutter_provider_architecture/widgets/display/image_loader_native.dart';

/// A robust, premium cross-platform network image loader.
///
/// Automatically uses native HTML elements via conditional imports on Web to bypass CORS restrictions
/// and CachedNetworkImage on Native platforms for disk caching.
class AppNetworkImage extends StatelessWidget {
  /// Constructor.
  const AppNetworkImage({
    super.key,
    required this.imageUrl,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
    this.placeholder,
    this.errorWidget,
  });

  /// The target image URL to load.
  final String imageUrl;

  /// How to fit the image inside the container.
  final BoxFit fit;

  /// Optional fixed width constraint.
  final double? width;

  /// Optional fixed height constraint.
  final double? height;

  /// Optional placeholder widget during loading state.
  final Widget? placeholder;

  /// Optional error fallback widget if load fails.
  final Widget? errorWidget;

  @override
  Widget build(BuildContext context) {
    if (imageUrl.isEmpty) {
      return errorWidget ?? _defaultErrorWidget();
    }

    return buildPlatformImage(
      imageUrl: imageUrl,
      fit: fit,
      width: width,
      height: height,
      placeholder: placeholder ?? _defaultPlaceholderWidget(),
      errorWidget: errorWidget ?? _defaultErrorWidget(),
    );
  }

  Widget _defaultPlaceholderWidget() {
    return const Center(
      child: CircularProgressIndicator(strokeWidth: 2.0),
    );
  }

  Widget _defaultErrorWidget() {
    return const Center(
      child: Icon(Icons.broken_image_rounded, size: 24.0),
    );
  }
}
