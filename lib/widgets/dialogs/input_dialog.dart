import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/core/theme/app_colors.dart';
import 'package:flutter_provider_architecture/core/theme/app_radius.dart';
import 'package:flutter_provider_architecture/core/theme/app_spacing.dart';
import 'package:flutter_provider_architecture/widgets/inputs/custom_text_field.dart';

/// Custom input collection dialog.
class InputDialog extends StatefulWidget {
  /// Constructor.
  const InputDialog({
    super.key,
    required this.title,
    required this.hintText,
    this.message,
    this.confirmText,
    this.cancelText,
  });

  /// Dialog title.
  final String title;

  /// Input hint text.
  final String hintText;

  /// Optional body message description.
  final String? message;

  /// Custom confirm button label.
  final String? confirmText;

  /// Custom cancel button label.
  final String? cancelText;

  @override
  State<InputDialog> createState() => _InputDialogState();
}

class _InputDialogState extends State<InputDialog> {
  final _controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Dialog(
      backgroundColor: isDark ? AppColors.darkCardBackground : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.borderRadiusMd,
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                widget.title,
                style: TextStyle(
                  color: isDark ? Colors.white : AppColors.textPrimary,
                  fontSize: 18.0,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (widget.message != null) ...[
                const SizedBox(height: AppSpacing.xs),
                Text(
                  widget.message!,
                  style: TextStyle(
                    color: isDark ? Colors.white70 : AppColors.textSecondary,
                    fontSize: 13.0,
                  ),
                ),
              ],
              const SizedBox(height: AppSpacing.md),
              CustomTextField(
                controller: _controller,
                label: widget.hintText,
                hint: widget.hintText,
                validator: (val) {
                  if (val == null || val.trim().isEmpty) {
                    return 'Input cannot be empty';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppSpacing.xl),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(null),
                    child: Text(
                      widget.cancelText ?? 'Cancel',
                      style: const TextStyle(
                        color: AppColors.textTertiary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState?.validate() ?? false) {
                        Navigator.of(context).pop(_controller.text.trim());
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: AppRadius.borderRadiusSm,
                      ),
                    ),
                    child: Text(
                      widget.confirmText ?? 'Submit',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
