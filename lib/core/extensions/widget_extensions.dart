import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

/// Convenience extensions on [Widget].
extension WidgetExtensions on Widget {
  /// Wrap with symmetric padding.
  Widget padAll(double value) => Padding(
        padding: EdgeInsets.all(value),
        child: this,
      );

  /// Wrap with horizontal padding.
  Widget padHorizontal(double value) => Padding(
        padding: EdgeInsets.symmetric(horizontal: value),
        child: this,
      );

  /// Wrap with vertical padding.
  Widget padVertical(double value) => Padding(
        padding: EdgeInsets.symmetric(vertical: value),
        child: this,
      );

  /// Wrap with custom padding.
  Widget padOnly({
    double left = 0,
    double top = 0,
    double right = 0,
    double bottom = 0,
  }) =>
      Padding(
        padding: EdgeInsets.only(
          left: left,
          top: top,
          right: right,
          bottom: bottom,
        ),
        child: this,
      );

  /// Center the widget.
  Widget get centered => Center(child: this);

  /// Expand in a Flex parent.
  Widget expanded({int flex = 1}) => Expanded(flex: flex, child: this);

  /// Flexible in a Flex parent.
  Widget flexible({int flex = 1}) => Flexible(flex: flex, child: this);

  /// Conditionally show/hide.
  Widget visible(bool isVisible) => isVisible ? this : const SizedBox.shrink();

  /// Wrap with opacity.
  Widget withOpacity(double opacity) => Opacity(
        opacity: opacity,
        child: this,
      );

  /// Wrap with InkWell tap handler.
  Widget onTap(VoidCallback? onTap) => GestureDetector(
        onTap: onTap,
        child: this,
      );

  /// Add a shimmer loading effect.
  Widget withShimmer({
    bool enabled = true,
    Color baseColor = const Color(0xFFE0E0E0),
    Color highlightColor = const Color(0xFFF5F5F5),
  }) =>
      enabled
          ? Shimmer.fromColors(
              baseColor: baseColor,
              highlightColor: highlightColor,
              child: this,
            )
          : this;

  /// Wrap with a hero tag.
  Widget hero(String tag) => Hero(tag: tag, child: this);

  /// Wrap with SafeArea.
  Widget get safeArea => SafeArea(child: this);

  /// Wrap with a SliverToBoxAdapter.
  Widget get sliver => SliverToBoxAdapter(child: this);
}
