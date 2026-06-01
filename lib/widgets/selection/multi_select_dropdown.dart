import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/core/theme/app_colors.dart';
import 'package:flutter_provider_architecture/core/theme/app_radius.dart';

/// Reusable multi-selection dropdown selector field.
class MultiSelectDropdown<T> extends StatelessWidget {
  /// Constructor.
  const MultiSelectDropdown({
    super.key,
    required this.items,
    required this.selectedValues,
    required this.onChanged,
    required this.hint,
    this.label,
  });

  /// The list of items.
  final List<DropdownMenuItem<T>> items;

  /// List of currently selected values.
  final List<T> selectedValues;

  /// Callback when dynamic selections alter.
  final void Function(List<T>) onChanged;

  /// Field hint.
  final String hint;

  /// Optional field label.
  final String? label;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final displayText = selectedValues.isEmpty
        ? hint
        : items
            .where((item) => selectedValues.contains(item.value))
            .map(
              (item) => item.child is Text
                  ? (item.child as Text).data
                  : item.value.toString(),
            )
            .join(', ');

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
          onTap: () => _showMultiSelectDialog(context),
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
                Expanded(
                  child: Text(
                    displayText,
                    style: TextStyle(
                      color: selectedValues.isEmpty
                          ? AppColors.textTertiary
                          : (isDark ? Colors.white : AppColors.textPrimary),
                      fontSize: 15.0,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Icon(
                  Icons.keyboard_arrow_down_outlined,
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

  void _showMultiSelectDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              backgroundColor:
                  isDark ? AppColors.darkCardBackground : Colors.white,
              title: Text(hint),
              shape: RoundedRectangleBorder(
                borderRadius: AppRadius.borderRadiusMd,
              ),
              content: SingleChildScrollView(
                child: ListBody(
                  children: items.map((item) {
                    final value = item.value as T;
                    final isChecked = selectedValues.contains(value);
                    return CheckboxListTile(
                      activeColor: AppColors.primary,
                      title: item.child,
                      value: isChecked,
                      onChanged: (checked) {
                        final updated = List<T>.from(selectedValues);
                        if (checked == true) {
                          updated.add(value);
                        } else {
                          updated.remove(value);
                        }
                        onChanged(updated);
                        setState(() {});
                      },
                    );
                  }).toList(),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('OK'),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
