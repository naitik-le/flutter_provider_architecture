import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/core/theme/app_colors.dart';
import 'package:flutter_provider_architecture/widgets/inputs/custom_text_field.dart';

/// Reusable password input field with stateful visibility toggles.
class PasswordField extends StatefulWidget {
  /// Constructor.
  const PasswordField({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
    this.validator,
  });

  /// Password controller.
  final TextEditingController controller;

  /// Input label.
  final String label;

  /// Input hint.
  final String hint;

  /// Custom validation logic.
  final String? Function(String?)? validator;

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  final ValueNotifier<bool> _obscureText = ValueNotifier<bool>(true);

  @override
  void dispose() {
    _obscureText.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ValueListenableBuilder<bool>(
      valueListenable: _obscureText,
      builder: (context, isObscured, _) {
        return CustomTextField(
          controller: widget.controller,
          label: widget.label,
          hint: widget.hint,
          obscureText: isObscured,
          prefixIcon: Icons.lock_outlined,
          keyboardType: TextInputType.visiblePassword,
          validator: widget.validator,
          suffixIcon: IconButton(
            icon: Icon(
              isObscured
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
              color: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.iconSecondary,
              size: 20.0,
            ),
            onPressed: () {
              _obscureText.value = !_obscureText.value;
            },
          ),
        );
      },
    );
  }
}
