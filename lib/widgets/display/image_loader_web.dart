import 'dart:html' as html;
import 'dart:ui_web' as ui_web;
import 'package:flutter/material.dart';

/// Web implementation using native HTML <img> element via HtmlElementView
/// to completely bypass CORS preflight and blocks on all web renderers (including CanvasKit).
Widget buildPlatformImage({
  required String imageUrl,
  required BoxFit fit,
  double? width,
  double? height,
  Widget? placeholder,
  Widget? errorWidget,
}) {
  final String objectFit;
  switch (fit) {
    case BoxFit.cover:
      objectFit = 'cover';
      break;
    case BoxFit.contain:
      objectFit = 'contain';
      break;
    case BoxFit.fill:
      objectFit = 'fill';
      break;
    case BoxFit.none:
      objectFit = 'none';
      break;
    default:
      objectFit = 'cover';
  }

  // Use a unique view type per URL to prevent loading cached elements
  final String viewType = 'img-${imageUrl.hashCode}-${fit.index}';

  // Register the element factory
  ui_web.platformViewRegistry.registerViewFactory(viewType, (int id) {
    return html.ImageElement()
      ..src = imageUrl
      ..style.width = '100%'
      ..style.height = '100%'
      ..style.border = 'none'
      ..style.objectFit = objectFit;
  });

  return SizedBox(
    width: width,
    height: height,
    child: HtmlElementView(viewType: viewType),
  );
}
