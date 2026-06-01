import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/core/theme/app_colors.dart';
import 'package:flutter_provider_architecture/core/theme/app_radius.dart';

/// Reusable bordered button for secondary or destructive actions.
class OutlineButton extends StatefulWidget {
  /// Constructor.
  const OutlineButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.borderColor,
    this.textColor,
    this.height = 52.0,
    this.width = double.infinity,
    this.isEnabled = true,
  });

  /// Button label.
  final String text;

  /// Callback when pressed.
  final VoidCallback onPressed;

  /// Custom border color.
  final Color? borderColor;

  /// Custom text color.
  final Color? textColor;

  /// Height.
  final double height;

  /// Width.
  final double width;

  /// Whether active.
  final bool isEnabled;

  @override
  State<OutlineButton> createState() => _OutlineButtonState();
}

class _OutlineButtonState extends State<OutlineButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.97).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final borderCol = widget.isEnabled
        ? (widget.borderColor ?? AppColors.primary)
        : AppColors.textTertiary;
    final txtColor = widget.isEnabled
        ? (widget.textColor ?? AppColors.primary)
        : AppColors.textTertiary;

    return GestureDetector(
      onTapDown: widget.isEnabled ? (_) => _controller.forward() : null,
      onTapUp: widget.isEnabled ? (_) => _controller.reverse() : null,
      onTapCancel: widget.isEnabled ? () => _controller.reverse() : null,
      onTap: widget.isEnabled ? widget.onPressed : null,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          width: widget.width,
          height: widget.height,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.transparent,
            border: Border.all(color: borderCol, width: 2.0),
            borderRadius: AppRadius.borderRadiusMd,
          ),
          child: Text(
            widget.text,
            style: TextStyle(
              color: txtColor,
              fontSize: 16.0,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
            ),
          ),
        ),
      ),
    );
  }
}
