import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/widgets/inputs/custom_text_field.dart';

/// Reusable email text field with standard suggestions and validation checks.
class EmailField extends StatelessWidget {
  /// Constructor.
  const EmailField({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
    this.validator,
  });

  /// The text controller.
  final TextEditingController controller;

  /// Input label.
  final String label;

  /// Input hint.
  final String hint;

  /// Optional validator callback (combines with standard email verification checks).
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      controller: controller,
      label: label,
      hint: hint,
      prefixIcon: Icons.email_outlined,
      keyboardType: TextInputType.emailAddress,
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Email is required';
        }
        final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
        if (!emailRegex.hasMatch(value.trim())) {
          return 'Enter a valid email address';
        }
        if (validator != null) {
          return validator!(value);
        }
        return null;
      },
    );
  }
}
