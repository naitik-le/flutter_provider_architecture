import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/core/theme/app_colors.dart';
import 'package:flutter_provider_architecture/core/theme/app_radius.dart';

/// Reusable status indicator chip for statuses (e.g. pending, completed, failed).
class StatusChip extends StatelessWidget {
  /// Constructor.
  const StatusChip({
    super.key,
    required this.status,
    this.backgroundColor,
    this.textColor,
  });

  /// The status string (e.g. 'success', 'pending', 'failed').
  final String status;

  /// Custom background override.
  final Color? backgroundColor;

  /// Custom text color override.
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color fg;

    final lowerStatus = status.toLowerCase();

    if (lowerStatus.contains('success') ||
        lowerStatus.contains('complete') ||
        lowerStatus.contains('active')) {
      bg = AppColors.successLight;
      fg = AppColors.success;
    } else if (lowerStatus.contains('pending') ||
        lowerStatus.contains('warning') ||
        lowerStatus.contains('progress')) {
      bg = AppColors.warningLight;
      fg = AppColors.warning;
    } else if (lowerStatus.contains('error') ||
        lowerStatus.contains('fail') ||
        lowerStatus.contains('reject')) {
      bg = AppColors.errorLight;
      fg = AppColors.error;
    } else {
      bg = AppColors.infoLight;
      fg = AppColors.info;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
      decoration: BoxDecoration(
        color: backgroundColor ?? bg,
        borderRadius: AppRadius.borderRadiusCircular,
      ),
      child: Text(
        status.toUpperCase(),
        style: TextStyle(
          color: textColor ?? fg,
          fontSize: 11.0,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
