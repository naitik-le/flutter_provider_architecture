import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/core/theme/app_colors.dart';
import 'package:flutter_provider_architecture/core/theme/app_radius.dart';
import 'package:flutter_provider_architecture/core/theme/app_shadows.dart';

/// Reusable premium container card with harmony theme borders and shadows.
class CustomCard extends StatelessWidget {
  /// Constructor.
  const CustomCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16.0),
    this.backgroundColor,
    this.borderColor,
    this.hasShadow = true,
  });

  /// Card body content.
  final Widget child;

  /// Inner padding.
  final EdgeInsetsGeometry padding;

  /// Custom background color.
  final Color? backgroundColor;

  /// Custom border color.
  final Color? borderColor;

  /// Whether active shadows should cast.
  final bool hasShadow;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final defaultBg = isDark ? AppColors.darkCardBackground : Colors.white;
    final defaultBorder = isDark ? AppColors.darkBorder : AppColors.borderLight;

    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor ?? defaultBg,
        borderRadius: AppRadius.borderRadiusMd,
        border: Border.all(
          color: borderColor ?? defaultBorder,
          width: 1.0,
        ),
        boxShadow: hasShadow && !isDark ? AppShadows.sm : null,
      ),
      child: child,
    );
  }
}
