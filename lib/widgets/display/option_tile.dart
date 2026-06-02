import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/core/extensions/context_extensions.dart';
import 'package:flutter_provider_architecture/core/theme/app_colors.dart';
import 'package:flutter_provider_architecture/core/theme/app_radius.dart';
import 'package:flutter_provider_architecture/core/theme/app_spacing.dart';

/// Reusable option/navigation tile with icon, title, optional subtitle,
/// and chevron trailing indicator.
///
/// Used for settings items, profile options, or any list-based
/// menu where tapping navigates to a detail screen.
class OptionTile extends StatelessWidget {
  /// Constructor.
  const OptionTile({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.onTap,
  });

  /// Leading icon displayed in a tinted container.
  final IconData icon;

  /// Primary title text.
  final String title;

  /// Optional secondary description below the title.
  final String? subtitle;

  /// Callback when the tile is tapped. If null, no chevron is shown.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: AppSpacing.xs),
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 12),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCardBackground : Colors.white,
          borderRadius: AppRadius.borderRadiusSm,
          border: Border.all(
            color: isDark ? AppColors.darkBorder : AppColors.border,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkPrimaryContainer.withOpacity(0.4) : AppColors.primaryContainer,
                borderRadius: AppRadius.borderRadiusSm,
              ),
              child: Icon(
                icon,
                color: isDark ? AppColors.darkPrimary : AppColors.primary,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(child: Text(title, style: context.textTheme.titleSmall)),
            const SizedBox(width: 12),
            if (subtitle != null)
              Text(
                subtitle!,
                style: context.textTheme.bodySmall?.copyWith(
                  color: AppColors.textTertiary,
                ),
              ),
            if (onTap != null)
              Icon(
                Icons.chevron_right,
                color: isDark ? AppColors.darkTextTertiary : AppColors.textTertiary,
              ),
          ],
        ),
      ),
    );
  }
}
