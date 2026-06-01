import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/core/theme/app_colors.dart';
import 'package:flutter_provider_architecture/core/theme/app_spacing.dart';
import 'package:flutter_provider_architecture/core/theme/app_text_styles.dart';
import 'package:flutter_provider_architecture/core/utils/snackbar_helper.dart';
import 'package:flutter_provider_architecture/modules/auth/provider/auth_provider.dart';
import 'package:flutter_provider_architecture/routes/app_routes.dart';
import 'package:flutter_provider_architecture/shared/enums/view_state.dart';
import 'package:flutter_provider_architecture/widgets/buttons/loading_button.dart';
import 'package:flutter_provider_architecture/widgets/inputs/otp_field.dart';
import 'package:provider/provider.dart';

/// Screen allowing the user to enter code digit boxes to verify session.
class OtpVerificationScreen extends StatelessWidget {
  /// Constructor.
  const OtpVerificationScreen({super.key, this.args});

  /// Navigated route arguments.
  final Map<String, dynamic>? args;

  @override
  Widget build(BuildContext context) {
    final email = args?['email'] ?? '';
    final isDark = Theme.of(context).brightness == Brightness.dark;
    String otpCode = '';

    Future<void> handleVerify() async {
      if (otpCode.length != 6) {
        SnackbarHelper.showError(context, 'Please enter the complete OTP');
        return;
      }

      final auth = context.read<AuthProvider>();
      final success = await auth.verifyOtp(otp: otpCode);

      if (success && context.mounted) {
        SnackbarHelper.showSuccess(context, 'Verified successfully!');
        Navigator.pushNamedAndRemoveUntil(
          context,
          Routes.login,
          (route) => false,
        );
      } else if (context.mounted && auth.errorMessage != null) {
        SnackbarHelper.showError(context, auth.errorMessage!);
      }
    }

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.surface,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0.0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.pagePaddingHorizontal,
            vertical: AppSpacing.pagePaddingVertical,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Verification',
                style: AppTextStyles.headlineMedium.copyWith(
                  color: isDark
                      ? AppColors.darkTextPrimary
                      : AppColors.textPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Enter the 6-digit code sent to $email',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: isDark
                      ? AppColors.darkTextSecondary
                      : AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: AppSpacing.xxl),
              OTPField(
                length: 6,
                onCompleted: (code) {
                  otpCode = code;
                  handleVerify();
                },
              ),
              const SizedBox(height: AppSpacing.xl),
              Consumer<AuthProvider>(
                builder: (context, auth, _) => LoadingButton(
                  text: 'Verify',
                  isLoading: auth.state == ViewState.loading,
                  onPressed: handleVerify,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Didn't receive the code? ",
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: isDark
                          ? AppColors.darkTextSecondary
                          : AppColors.textPrimary,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      SnackbarHelper.showSuccess(
                        context,
                        'New OTP code sent!',
                      );
                    },
                    child: const Text('Resend'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
