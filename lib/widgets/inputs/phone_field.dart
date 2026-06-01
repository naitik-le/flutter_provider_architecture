import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/widgets/inputs/custom_text_field.dart';

/// Reusable telephone text field displaying standard country dialing prefix.
class PhoneField extends StatelessWidget {
  /// Constructor.
  const PhoneField({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
    this.countryCode = '+91',
    this.validator,
  });

  /// Text controller.
  final TextEditingController controller;

  /// Input label.
  final String label;

  /// Input hint.
  final String hint;

  /// Pre-defined country dialing code.
  final String countryCode;

  /// Validator.
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      controller: controller,
      label: label,
      hint: hint,
      prefixIcon: Icons.phone_outlined,
      keyboardType: TextInputType.phone,
      validator: validator,
      suffixIcon: Container(
        padding: const EdgeInsets.only(right: 12.0),
        alignment: Alignment.centerRight,
        width: 60.0,
        child: Text(
          countryCode,
          style: TextStyle(
            color: Theme.of(context).brightness == Brightness.dark
                ? Colors.white70
                : Colors.black54,
            fontSize: 14.0,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
