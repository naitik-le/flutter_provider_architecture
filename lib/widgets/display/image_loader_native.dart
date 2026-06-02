import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

/// Native implementation using CachedNetworkImage.
Widget buildPlatformImage({
  required String imageUrl,
  required BoxFit fit,
  double? width,
  double? height,
  Widget? placeholder,
  Widget? errorWidget,
}) {
  return CachedNetworkImage(
    imageUrl: imageUrl,
    fit: fit,
    width: width,
    height: height,
    placeholder: placeholder != null ? (context, url) => placeholder : null,
    errorWidget: errorWidget != null ? (context, url, error) => errorWidget : null,
  );
}
