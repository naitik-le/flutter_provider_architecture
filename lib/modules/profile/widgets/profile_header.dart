import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/core/extensions/context_extensions.dart';
import 'package:flutter_provider_architecture/core/theme/app_colors.dart';
import 'package:flutter_provider_architecture/core/theme/app_radius.dart';
import 'package:flutter_provider_architecture/core/theme/app_spacing.dart';
import 'package:flutter_provider_architecture/widgets/display/user_avatar.dart';

/// Profile header card displaying user avatar, name, and email
/// with a gradient background.
class ProfileHeader extends StatelessWidget {
  /// Constructor.
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: AppSpacing.allLg,
      decoration: BoxDecoration(
        gradient: isDark
            ? LinearGradient(
                colors: [
                  AppColors.darkCardBackground,
                  AppColors.darkSurfaceVariant.withOpacity(0.5),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : LinearGradient(
                colors: [
                  AppColors.primaryContainer.withOpacity(0.4),
                  AppColors.secondaryContainer.withOpacity(0.3),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
        borderRadius: AppRadius.borderRadiusMd,
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.border,
        ),
      ),
      child: Column(
        children: [
          const UserAvatar(
            name: 'John Doe',
            radius: 44.0,
          ),
          AppSpacing.vMd,
          Text(
            'John Doe',
            style: context.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          AppSpacing.vXxs,
          Text(
            'john.doe@example.com',
            style: context.textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
