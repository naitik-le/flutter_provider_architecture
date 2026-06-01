import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/core/theme/app_colors.dart';
import 'package:flutter_provider_architecture/core/theme/app_radius.dart';
import 'package:flutter_provider_architecture/core/theme/app_spacing.dart';

/// Reusable primary button housing an icon + text.
class IconTextButton extends StatefulWidget {
  /// Constructor.
  const IconTextButton({
    super.key,
    required this.text,
    required this.icon,
    required this.onPressed,
    this.backgroundColor,
    this.textColor,
    this.height = 52.0,
    this.width = double.infinity,
    this.isTrailing = false,
  });

  /// Button label.
  final String text;

  /// Icon.
  final IconData icon;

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

  /// Set to true to display icon trailing the text, otherwise leading.
  final bool isTrailing;

  @override
  State<IconTextButton> createState() => _IconTextButtonState();
}

class _IconTextButtonState extends State<IconTextButton>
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
    final bgColor = widget.backgroundColor ?? AppColors.primary;
    final txtColor = widget.textColor ?? Colors.white;

    final children = <Widget>[
      Icon(widget.icon, color: txtColor, size: 20.0),
      const SizedBox(width: AppSpacing.sm),
      Text(
        widget.text,
        style: TextStyle(
          color: txtColor,
          fontSize: 16.0,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.5,
        ),
      ),
    ];

    if (widget.isTrailing) {
      // Reverse children
      children.setRange(0, 3, [children[2], children[1], children[0]]);
    }

    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) => _controller.reverse(),
      onTapCancel: () => _controller.reverse(),
      onTap: widget.onPressed,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          width: widget.width,
          height: widget.height,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: AppRadius.borderRadiusMd,
            boxShadow: [
              BoxShadow(
                color: bgColor.withOpacity(0.24),
                blurRadius: 12.0,
                offset: const Offset(0.0, 4.0),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: children,
          ),
        ),
      ),
    );
  }
}
