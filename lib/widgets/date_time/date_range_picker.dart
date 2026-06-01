import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/core/theme/app_colors.dart';
import 'package:flutter_provider_architecture/core/theme/app_radius.dart';
import 'package:intl/intl.dart';

/// Reusable date range selection text field.
class DateRangePicker extends StatelessWidget {
  /// Constructor.
  const DateRangePicker({
    super.key,
    required this.startDate,
    required this.endDate,
    required this.onRangeSelected,
    required this.hint,
    this.label,
  });

  /// The start date.
  final DateTime? startDate;

  /// The end date.
  final DateTime? endDate;

  /// Callback when range changes.
  final void Function(DateTime, DateTime) onRangeSelected;

  /// Field hint.
  final String hint;

  /// Optional field label.
  final String? label;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final displayText = (startDate == null || endDate == null)
        ? hint
        : '${DateFormat('dd MMM').format(startDate!)} - ${DateFormat('dd MMM yyyy').format(endDate!)}';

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
          onTap: () => _pickDateRange(context),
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
                    color: (startDate == null || endDate == null)
                        ? AppColors.textTertiary
                        : (isDark ? Colors.white : AppColors.textPrimary),
                    fontSize: 15.0,
                  ),
                ),
                Icon(
                  Icons.date_range_outlined,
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

  Future<void> _pickDateRange(BuildContext context) async {
    final pickedRange = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      initialDateRange: startDate != null && endDate != null
          ? DateTimeRange(start: startDate!, end: endDate!)
          : null,
    );

    if (pickedRange != null) {
      onRangeSelected(pickedRange.start, pickedRange.end);
    }
  }
}
