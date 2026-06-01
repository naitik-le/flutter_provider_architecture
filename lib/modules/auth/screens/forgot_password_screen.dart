import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/core/theme/app_colors.dart';
import 'package:flutter_provider_architecture/core/theme/app_spacing.dart';
import 'package:flutter_provider_architecture/core/utils/device_helper.dart';
import 'package:flutter_provider_architecture/core/utils/snackbar_helper.dart';
import 'package:flutter_provider_architecture/modules/auth/provider/auth_provider.dart';
import 'package:flutter_provider_architecture/routes/app_routes.dart';
import 'package:flutter_provider_architecture/shared/enums/view_state.dart';
import 'package:flutter_provider_architecture/widgets/buttons/loading_button.dart';
import 'package:flutter_provider_architecture/widgets/inputs/email_field.dart';
import 'package:provider/provider.dart';

/// Screen allowing the user to request a password reset code.
class ForgotPasswordScreen extends StatefulWidget {
  /// Constructor.
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _handleForgotPassword() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    DeviceHelper.hideKeyboard(context);
    final auth = context.read<AuthProvider>();

    final success = await auth.forgotPassword(
      email: _emailController.text.trim(),
    );

    if (success && mounted) {
      SnackbarHelper.showSuccess(context, 'OTP sent to your email!');
      Navigator.pushNamed(
        context,
        Routes.otpVerification,
        arguments: {
          'email': _emailController.text.trim(),
          'type': 'forgot_password',
        },
      );
    } else if (mounted && auth.errorMessage != null) {
      SnackbarHelper.showError(context, auth.errorMessage!);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : Colors.white,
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
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Forgot Password?',
                  style: TextStyle(
                    color: isDark ? Colors.white : AppColors.textPrimary,
                    fontSize: 28.0,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Enter your email and we\'ll send you a verification code.',
                  style: TextStyle(
                    color: isDark ? Colors.white70 : AppColors.textSecondary,
                    fontSize: 14.0,
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                EmailField(
                  controller: _emailController,
                  label: 'Email',
                  hint: 'Enter your registered email',
                ),
                const SizedBox(height: AppSpacing.xl),
                Consumer<AuthProvider>(
                  builder: (context, auth, _) => LoadingButton(
                    text: 'Send OTP',
                    isLoading: auth.state == ViewState.loading,
                    onPressed: _handleForgotPassword,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
