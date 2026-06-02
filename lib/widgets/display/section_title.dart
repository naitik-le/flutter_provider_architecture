import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/core/extensions/context_extensions.dart';
import 'package:flutter_provider_architecture/core/theme/app_colors.dart';
import 'package:flutter_provider_architecture/core/theme/app_spacing.dart';

/// Reusable uppercase section title with letter-spacing.
///
/// Commonly used to label groups of options in settings, profile,
/// or any list-based screen.
class SectionTitle extends StatelessWidget {
  /// Constructor.
  const SectionTitle({
    super.key,
    required this.title,
  });

  /// The section heading text (auto-uppercased).
  final String title;

  @override
  Widget build(BuildContext context) {
    return CustomPadding.only(
      left: AppSpacing.xxs,
      child: Text(
        title.toUpperCase(),
        style: context.textTheme.labelMedium?.copyWith(
          color: AppColors.textTertiary,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.0,
        ),
      ),
    );
  }
}
