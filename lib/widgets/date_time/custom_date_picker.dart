import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/core/theme/app_colors.dart';
import 'package:flutter_provider_architecture/core/theme/app_radius.dart';
import 'package:intl/intl.dart';

/// Reusable date selection text field.
class CustomDatePicker extends StatelessWidget {
  /// Constructor.
  const CustomDatePicker({
    super.key,
    required this.selectedDate,
    required this.onDateSelected,
    required this.hint,
    this.label,
  });

  /// Currently selected DateTime.
  final DateTime? selectedDate;

  /// Triggered once a DateTime is selected.
  final void Function(DateTime) onDateSelected;

  /// Input field hint.
  final String hint;

  /// Optional input field label.
  final String? label;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final displayText = selectedDate == null
        ? hint
        : DateFormat('dd MMM yyyy').format(selectedDate!);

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
        GestureDetector(
          onTap: () => _pickDate(context),
          child: Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkCardBackground : Colors.white,
              borderRadius: AppRadius.borderRadiusMd,
              border: Border.all(
                color: isDark ? AppColors.darkBorder : AppColors.borderLight,
                width: 1.0,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  displayText,
                  style: TextStyle(
                    color: selectedDate == null
                        ? AppColors.textTertiary
                        : (isDark ? Colors.white : AppColors.textPrimary),
                    fontSize: 15.0,
                  ),
                ),
                Icon(
                  Icons.calendar_month_outlined,
                  color: isDark ? Colors.white70 : AppColors.textSecondary,
                  size: 20.0,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _pickDate(BuildContext context) async {
    final initial = selectedDate ?? DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      onDateSelected(picked);
    }
  }
}
