import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/core/theme/app_colors.dart';
import 'package:flutter_provider_architecture/core/theme/app_spacing.dart';
import 'package:flutter_provider_architecture/core/utils/device_helper.dart';
import 'package:flutter_provider_architecture/core/utils/snackbar_helper.dart';
import 'package:flutter_provider_architecture/modules/auth/provider/auth_provider.dart';
import 'package:flutter_provider_architecture/routes/app_routes.dart';
import 'package:flutter_provider_architecture/shared/enums/view_state.dart';
import 'package:flutter_provider_architecture/widgets/buttons/loading_button.dart';
import 'package:flutter_provider_architecture/widgets/inputs/custom_text_field.dart';
import 'package:flutter_provider_architecture/widgets/inputs/email_field.dart';
import 'package:flutter_provider_architecture/widgets/inputs/password_field.dart';
import 'package:flutter_provider_architecture/widgets/inputs/phone_field.dart';
import 'package:provider/provider.dart';

/// Screen allowing the user to create a new account.
class RegisterScreen extends StatefulWidget {
  /// Constructor.
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _handleRegister() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    DeviceHelper.hideKeyboard(context);
    final auth = context.read<AuthProvider>();

    final success = await auth.register(
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      password: _passwordController.text,
      phone: _phoneController.text.trim(),
    );

    if (success && mounted) {
      SnackbarHelper.showSuccess(
        context,
        'Registration successful! Please login.',
      );
      Navigator.pushReplacementNamed(context, Routes.login);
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
        title: const Text('Create Account'),
        backgroundColor: Colors.transparent,
        elevation: 0.0,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.pagePaddingHorizontal,
              vertical: AppSpacing.pagePaddingVertical,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Join Us',
                      style: TextStyle(
                        color: isDark ? Colors.white : AppColors.textPrimary,
                        fontSize: 28.0,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'Create your account to get started',
                      style: TextStyle(
                        color:
                            isDark ? Colors.white70 : AppColors.textSecondary,
                        fontSize: 14.0,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    CustomTextField(
                      controller: _nameController,
                      label: 'Full Name',
                      hint: 'Enter your full name',
                      prefixIcon: Icons.person_outline,
                      validator: (v) =>
                          (v?.isEmpty ?? true) ? 'Name is required' : null,
                    ),
                    const SizedBox(height: AppSpacing.fieldGap),
                    EmailField(
                      controller: _emailController,
                      label: 'Email',
                      hint: 'Enter your email',
                    ),
                    const SizedBox(height: AppSpacing.fieldGap),
                    PhoneField(
                      controller: _phoneController,
                      label: 'Phone',
                      hint: 'Enter your phone number',
                      validator: (v) =>
                          (v?.isEmpty ?? true) ? 'Phone is required' : null,
                    ),
                    const SizedBox(height: AppSpacing.fieldGap),
                    PasswordField(
                      controller: _passwordController,
                      label: 'Password',
                      hint: 'Create a password',
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Password is required';
                        }
                        if (value.length < 8) return 'Minimum 8 characters';
                        return null;
                      },
                    ),
                    const SizedBox(height: AppSpacing.fieldGap),
                    PasswordField(
                      controller: _confirmPasswordController,
                      label: 'Confirm Password',
                      hint: 'Re-enter your password',
                      validator: (value) {
                        if (value != _passwordController.text) {
                          return 'Passwords do not match';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    Consumer<AuthProvider>(
                      builder: (context, auth, _) => LoadingButton(
                        text: 'Create Account',
                        isLoading: auth.state == ViewState.loading,
                        onPressed: _handleRegister,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Already have an account? ',
                          style: TextStyle(
                            color:
                                isDark ? Colors.white70 : AppColors.textPrimary,
                          ),
                        ),
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Sign In'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
