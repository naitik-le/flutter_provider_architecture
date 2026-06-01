import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/core/theme/app_colors.dart';
import 'package:flutter_provider_architecture/core/theme/app_radius.dart';

/// Reusable time selection text field.
class CustomTimePicker extends StatelessWidget {
  /// Constructor.
  const CustomTimePicker({
    super.key,
    required this.selectedTime,
    required this.onTimeSelected,
    required this.hint,
    this.label,
  });

  /// Selected time of day.
  final TimeOfDay? selectedTime;

  /// Triggered once a time is selected.
  final void Function(TimeOfDay) onTimeSelected;

  /// Field hint.
  final String hint;

  /// Optional field label.
  final String? label;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final displayText =
        selectedTime == null ? hint : selectedTime!.format(context);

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
          onTap: () => _pickTime(context),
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
                    color: selectedTime == null
                        ? AppColors.textTertiary
                        : (isDark ? Colors.white : AppColors.textPrimary),
                    fontSize: 15.0,
                  ),
                ),
                Icon(
                  Icons.access_time_outlined,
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

  Future<void> _pickTime(BuildContext context) async {
    final initial = selectedTime ?? TimeOfDay.now();
    final picked = await showTimePicker(
      context: context,
      initialTime: initial,
    );
    if (picked != null) {
      onTimeSelected(picked);
    }
  }
}
