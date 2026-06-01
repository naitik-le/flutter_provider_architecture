import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/core/theme/app_colors.dart';
import 'package:flutter_provider_architecture/widgets/bottom_sheets/custom_bottom_sheet.dart';

/// Reusable bottom sheet displaying options to select.
class SelectionBottomSheet<T> extends StatelessWidget {
  /// Constructor.
  const SelectionBottomSheet({
    super.key,
    required this.title,
    required this.items,
    required this.itemLabelBuilder,
    required this.onItemSelected,
    this.selectedValue,
  });

  /// Sheet title.
  final String title;

  /// Option items list.
  final List<T> items;

  /// Mapping callback to resolve text display labels.
  final String Function(T) itemLabelBuilder;

  /// Triggered on item selection.
  final void Function(T) onItemSelected;

  /// Pre-selected option value.
  final T? selectedValue;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return CustomBottomSheet(
      title: title,
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: items.length,
        separatorBuilder: (context, index) => Divider(
          color: isDark ? AppColors.darkBorder : AppColors.borderLight,
        ),
        itemBuilder: (context, index) {
          final item = items[index];
          final isSelected = item == selectedValue;

          return ListTile(
            title: Text(
              itemLabelBuilder(item),
              style: TextStyle(
                color: isSelected
                    ? AppColors.primary
                    : (isDark ? Colors.white : AppColors.textPrimary),
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
            trailing: isSelected
                ? const Icon(Icons.check, color: AppColors.primary)
                : null,
            onTap: () {
              onItemSelected(item);
              Navigator.of(context).pop();
            },
          );
        },
      ),
    );
  }
}
