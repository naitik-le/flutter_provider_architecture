import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/core/theme/app_colors.dart';
import 'package:flutter_provider_architecture/core/theme/app_radius.dart';

/// Reusable premium primary button widget with micro-animations.
class CustomButton extends StatefulWidget {
  /// Constructor.
  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.backgroundColor,
    this.textColor,
    this.height = 52.0,
    this.width = double.infinity,
    this.isEnabled = true,
  });

  /// The text displayed on the button.
  final String text;

  /// Callback when pressed.
  final VoidCallback onPressed;

  /// Custom background color.
  final Color? backgroundColor;

  /// Custom text color.
  final Color? textColor;

  /// Height.
  final double height;

  /// Width.
  final double width;

  /// Whether the button is enabled.
  final bool isEnabled;

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton>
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
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.96).animate(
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
    final bgColor = widget.isEnabled
        ? (widget.backgroundColor ?? AppColors.primary)
        : AppColors.textTertiary;
    final txtColor = widget.textColor ?? Colors.white;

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
            color: bgColor,
            borderRadius: AppRadius.borderRadiusMd,
            boxShadow: widget.isEnabled
                ? [
                    BoxShadow(
                      color: bgColor.withOpacity(0.24),
                      blurRadius: 12.0,
                      offset: const Offset(0.0, 4.0),
                    ),
                  ]
                : null,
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
