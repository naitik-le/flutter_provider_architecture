import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/core/theme/app_colors.dart';
import 'package:flutter_provider_architecture/core/theme/app_spacing.dart';
import 'package:flutter_provider_architecture/core/utils/snackbar_helper.dart';
import 'package:flutter_provider_architecture/widgets/buttons/custom_button.dart';
import 'package:flutter_provider_architecture/widgets/inputs/custom_text_field.dart';
import 'package:flutter_provider_architecture/widgets/inputs/email_field.dart';
import 'package:flutter_provider_architecture/widgets/inputs/phone_field.dart';

/// Screen allowing the user to update their profile info.
class EditProfileScreen extends StatefulWidget {
  /// Constructor.
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController(text: 'John Doe');
  final _emailController = TextEditingController(text: 'john.doe@example.com');
  final _phoneController = TextEditingController(text: '9876543210');

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : Colors.white,
      appBar: AppBar(title: const Text('Edit Profile')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.pagePaddingHorizontal),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const SizedBox(height: AppSpacing.lg),
              CustomTextField(
                controller: _nameController,
                label: 'Full Name',
                hint: 'Enter your full name',
                prefixIcon: Icons.person_outline,
                validator: (val) =>
                    (val?.isEmpty ?? true) ? 'Name is required' : null,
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
              ),
              const SizedBox(height: AppSpacing.xl),
              CustomButton(
                text: 'Save Changes',
                onPressed: () {
                  if (_formKey.currentState?.validate() ?? false) {
                    Navigator.pop(context);
                    SnackbarHelper.showSuccess(context, 'Profile updated!');
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
