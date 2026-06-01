import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/core/theme/app_colors.dart';
import 'package:flutter_provider_architecture/core/theme/app_radius.dart';
import 'package:flutter_provider_architecture/core/theme/app_spacing.dart';

/// Social logins type enum.
enum SocialType {
  /// Google authentication
  google,

  /// Apple ID authentication
  apple,

  /// Facebook authentication
  facebook,
}

/// Reusable social media login button for quick onboarding.
class SocialLoginButton extends StatelessWidget {
  /// Constructor.
  const SocialLoginButton({
    super.key,
    required this.type,
    required this.onPressed,
    this.width = double.infinity,
    this.height = 52.0,
  });

  /// The social platform type.
  final SocialType type;

  /// Callback when pressed.
  final VoidCallback onPressed;

  /// Width.
  final double width;

  /// Height.
  final double height;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    Color buttonColor;
    Color textColor;
    String label;
    IconData icon;
    Color iconColor;

    switch (type) {
      case SocialType.google:
        buttonColor = isDark ? AppColors.darkCardBackground : Colors.white;
        textColor = isDark ? Colors.white : AppColors.textPrimary;
        label = 'Continue with Google';
        icon = Icons.g_mobiledata;
        iconColor = Colors.red;
        break;
      case SocialType.apple:
        buttonColor = isDark ? Colors.white : Colors.black;
        textColor = isDark ? Colors.black : Colors.white;
        label = 'Continue with Apple';
        icon = Icons.apple;
        iconColor = isDark ? Colors.black : Colors.white;
        break;
      case SocialType.facebook:
        buttonColor = const Color(0xFF1877F2);
        textColor = Colors.white;
        label = 'Continue with Facebook';
        icon = Icons.facebook;
        iconColor = Colors.white;
        break;
    }

    return SizedBox(
      width: width,
      height: height,
      child: OutlinedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, color: iconColor, size: 24.0),
        label: Text(
          label,
          style: TextStyle(
            color: textColor,
            fontSize: 15.0,
            fontWeight: FontWeight.w600,
          ),
        ),
        style: OutlinedButton.styleFrom(
          backgroundColor: buttonColor,
          side: BorderSide(
            color: isDark ? AppColors.darkBorder : AppColors.border,
            width: 1.0,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: AppRadius.borderRadiusMd,
          ),
          elevation: 0.0,
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        ),
      ),
    );
  }
}
