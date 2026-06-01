import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/core/theme/app_colors.dart';
import 'package:flutter_provider_architecture/core/theme/app_radius.dart';

/// Reusable dropdown select field.
class CustomDropdown<T> extends StatelessWidget {
  /// Constructor.
  const CustomDropdown({
    super.key,
    required this.items,
    required this.value,
    required this.onChanged,
    required this.hint,
    this.label,
  });

  /// Items list.
  final List<DropdownMenuItem<T>> items;

  /// Currently selected value.
  final T? value;

  /// Triggered on change.
  final void Function(T?) onChanged;

  /// Field hint.
  final String hint;

  /// Field label.
  final String? label;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(
            label!,
            style: TextStyle(
              color: isDark ? Colors.white70 : AppColors.textSecondary,
              fontSize: 14.0,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 6.0),
        ],
        DropdownButtonFormField<T>(
          items: items,
          initialValue: value,
          onChanged: onChanged,
          icon: Icon(
            Icons.keyboard_arrow_down_outlined,
            color: isDark ? Colors.white70 : AppColors.textSecondary,
            size: 20.0,
          ),
          style: TextStyle(
            color: isDark ? Colors.white : AppColors.textPrimary,
            fontSize: 15.0,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(
              color: AppColors.textTertiary,
              fontSize: 14.0,
            ),
            filled: true,
            fillColor: isDark ? AppColors.darkCardBackground : Colors.white,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            border: OutlineInputBorder(
              borderRadius: AppRadius.borderRadiusMd,
              borderSide: BorderSide(
                color: isDark ? AppColors.darkBorder : AppColors.border,
                width: 1.0,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: AppRadius.borderRadiusMd,
              borderSide: BorderSide(
                color: isDark ? AppColors.darkBorder : AppColors.borderLight,
                width: 1.0,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: AppRadius.borderRadiusMd,
              borderSide: const BorderSide(
                color: AppColors.primary,
                width: 2.0,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
