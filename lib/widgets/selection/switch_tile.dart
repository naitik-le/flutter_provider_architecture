import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/core/theme/app_colors.dart';
import 'package:flutter_provider_architecture/core/theme/app_radius.dart';
import 'package:flutter_provider_architecture/core/theme/app_spacing.dart';
import 'package:flutter_provider_architecture/widgets/selection/custom_switch.dart';

/// Reusable toggle switch tile with a leading icon and a [CustomSwitch].
///
/// Designed for settings screens where a boolean preference needs
/// to be toggled (e.g., Dark Mode, Notifications, System Theme).
class SwitchTile extends StatelessWidget {
  /// Constructor.
  const SwitchTile({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  /// Leading icon displayed in a tinted container.
  final IconData icon;

  /// Human-readable label for the switch.
  final String label;

  /// Current switch state.
  final bool value;

  /// Callback when toggled.
  final void Function(bool) onChanged;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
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
          Expanded(
            child: CustomSwitch(
              value: value,
              onChanged: onChanged,
              label: label,
            ),
          ),
        ],
      ),
    );
  }
}
