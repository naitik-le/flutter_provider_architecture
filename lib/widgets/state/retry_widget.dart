import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/core/theme/app_colors.dart';
import 'package:flutter_provider_architecture/core/theme/app_radius.dart';
import 'package:flutter_provider_architecture/core/theme/app_spacing.dart';

/// Reusable premium retry trigger button.
class RetryWidget extends StatelessWidget {
  /// Constructor.
  const RetryWidget({
    super.key,
    required this.onRetry,
    this.message = 'Please try again',
  });

  /// The retry action callback.
  final VoidCallback onRetry;

  /// Accompanying description text.
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            message,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14.0,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          OutlinedButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh_outlined, size: 18.0),
            label: const Text('Retry'),
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: AppColors.primary),
              shape: RoundedRectangleBorder(
                borderRadius: AppRadius.borderRadiusSm,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
