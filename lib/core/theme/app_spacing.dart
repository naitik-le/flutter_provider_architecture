import 'package:flutter/material.dart';

/// Spacing tokens for consistent layout rhythm.
class AppSpacing {
  AppSpacing._();

  // ══════════════════════════════════════════════
  //  RAW SPACING VALUES
  // ══════════════════════════════════════════════

  static const double xxxs = 2;
  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;
  static const double xxxl = 64;

  // ── Page Padding ──
  static const double pagePaddingHorizontal = 16;
  static const double pagePaddingVertical = 24;

  // ── Section Spacing ──
  static const double sectionGap = 24;
  static const double itemGap = 12;
  static const double fieldGap = 16;

  // ══════════════════════════════════════════════
  //  PRE-BUILT SIZEDBOX — VERTICAL (HEIGHT)
  // ══════════════════════════════════════════════

  /// `SizedBox(height: 2)`
  static const SizedBox vXxxs = SizedBox(height: xxxs);

  /// `SizedBox(height: 4)`
  static const SizedBox vXxs = SizedBox(height: xxs);

  /// `SizedBox(height: 8)`
  static const SizedBox vXs = SizedBox(height: xs);

  /// `SizedBox(height: 12)`
  static const SizedBox vSm = SizedBox(height: sm);

  /// `SizedBox(height: 16)`
  static const SizedBox vMd = SizedBox(height: md);

  /// `SizedBox(height: 24)`
  static const SizedBox vLg = SizedBox(height: lg);

  /// `SizedBox(height: 32)`
  static const SizedBox vXl = SizedBox(height: xl);

  /// `SizedBox(height: 48)`
  static const SizedBox vXxl = SizedBox(height: xxl);

  /// `SizedBox(height: 64)`
  static const SizedBox vXxxl = SizedBox(height: xxxl);

  /// `SizedBox(height: 24)` — alias for section gap
  static const SizedBox vSectionGap = SizedBox(height: sectionGap);

  /// `SizedBox(height: 16)` — alias for field gap
  static const SizedBox vFieldGap = SizedBox(height: fieldGap);

  /// `SizedBox(height: 12)` — alias for item gap
  static const SizedBox vItemGap = SizedBox(height: itemGap);

  // ══════════════════════════════════════════════
  //  PRE-BUILT SIZEDBOX — HORIZONTAL (WIDTH)
  // ══════════════════════════════════════════════

  /// `SizedBox(width: 2)`
  static const SizedBox hXxxs = SizedBox(width: xxxs);

  /// `SizedBox(width: 4)`
  static const SizedBox hXxs = SizedBox(width: xxs);

  /// `SizedBox(width: 8)`
  static const SizedBox hXs = SizedBox(width: xs);

  /// `SizedBox(width: 12)`
  static const SizedBox hSm = SizedBox(width: sm);

  /// `SizedBox(width: 16)`
  static const SizedBox hMd = SizedBox(width: md);

  /// `SizedBox(width: 24)`
  static const SizedBox hLg = SizedBox(width: lg);

  /// `SizedBox(width: 32)`
  static const SizedBox hXl = SizedBox(width: xl);

  /// `SizedBox(width: 48)`
  static const SizedBox hXxl = SizedBox(width: xxl);

  /// `SizedBox(width: 64)`
  static const SizedBox hXxxl = SizedBox(width: xxxl);

  // ══════════════════════════════════════════════
  //  PRE-BUILT EDGEINSETS — ALL SIDES
  // ══════════════════════════════════════════════

  /// `EdgeInsets.all(2)`
  static const EdgeInsets allXxxs = EdgeInsets.all(xxxs);

  /// `EdgeInsets.all(4)`
  static const EdgeInsets allXxs = EdgeInsets.all(xxs);

  /// `EdgeInsets.all(8)`
  static const EdgeInsets allXs = EdgeInsets.all(xs);

  /// `EdgeInsets.all(12)`
  static const EdgeInsets allSm = EdgeInsets.all(sm);

  /// `EdgeInsets.all(16)`
  static const EdgeInsets allMd = EdgeInsets.all(md);

  /// `EdgeInsets.all(24)`
  static const EdgeInsets allLg = EdgeInsets.all(lg);

  /// `EdgeInsets.all(32)`
  static const EdgeInsets allXl = EdgeInsets.all(xl);

  /// `EdgeInsets.all(48)`
  static const EdgeInsets allXxl = EdgeInsets.all(xxl);

  // ══════════════════════════════════════════════
  //  PRE-BUILT EDGEINSETS — SYMMETRIC HORIZONTAL
  // ══════════════════════════════════════════════

  /// `EdgeInsets.symmetric(horizontal: 4)`
  static const EdgeInsets horizXxs = EdgeInsets.symmetric(horizontal: xxs);

  /// `EdgeInsets.symmetric(horizontal: 8)`
  static const EdgeInsets horizXs = EdgeInsets.symmetric(horizontal: xs);

  /// `EdgeInsets.symmetric(horizontal: 12)`
  static const EdgeInsets horizSm = EdgeInsets.symmetric(horizontal: sm);

  /// `EdgeInsets.symmetric(horizontal: 16)`
  static const EdgeInsets horizMd = EdgeInsets.symmetric(horizontal: md);

  /// `EdgeInsets.symmetric(horizontal: 24)`
  static const EdgeInsets horizLg = EdgeInsets.symmetric(horizontal: lg);

  // ══════════════════════════════════════════════
  //  PRE-BUILT EDGEINSETS — SYMMETRIC VERTICAL
  // ══════════════════════════════════════════════

  /// `EdgeInsets.symmetric(vertical: 4)`
  static const EdgeInsets vertXxs = EdgeInsets.symmetric(vertical: xxs);

  /// `EdgeInsets.symmetric(vertical: 8)`
  static const EdgeInsets vertXs = EdgeInsets.symmetric(vertical: xs);

  /// `EdgeInsets.symmetric(vertical: 12)`
  static const EdgeInsets vertSm = EdgeInsets.symmetric(vertical: sm);

  /// `EdgeInsets.symmetric(vertical: 16)`
  static const EdgeInsets vertMd = EdgeInsets.symmetric(vertical: md);

  /// `EdgeInsets.symmetric(vertical: 24)`
  static const EdgeInsets vertLg = EdgeInsets.symmetric(vertical: lg);

  // ══════════════════════════════════════════════
  //  PRE-BUILT EDGEINSETS — PAGE PADDING
  // ══════════════════════════════════════════════

  /// Standard page padding: `EdgeInsets.all(16)`
  static const EdgeInsets pagePaddingAll =
      EdgeInsets.all(pagePaddingHorizontal);

  /// Standard page padding: `EdgeInsets.symmetric(horizontal: 16)`
  static const EdgeInsets pagePaddingH = EdgeInsets.symmetric(
    horizontal: pagePaddingHorizontal,
  );

  /// Standard page padding: `EdgeInsets.symmetric(horizontal: 16, vertical: 16)`
  static const EdgeInsets pagePaddingHV = EdgeInsets.symmetric(
    horizontal: pagePaddingHorizontal,
    vertical: md,
  );
}

/// A semantic layout widget that wraps [Padding] with pre-configured
/// constructor factories tied to the [AppSpacing] tokens system.
class CustomPadding extends StatelessWidget {
  /// The widget below this widget in the tree.
  final Widget child;

  /// The amount of space by which to inset the child.
  final EdgeInsetsGeometry padding;

  /// Default constructor requiring [padding] and [child].
  const CustomPadding({
    super.key,
    required this.padding,
    required this.child,
  });

  /// CustomPadding with uniform padding on all sides.
  CustomPadding.all(double value, {super.key, required this.child})
      : padding = EdgeInsets.all(value);

  /// CustomPadding with symmetric horizontal padding.
  CustomPadding.horizontal(double value, {super.key, required this.child})
      : padding = EdgeInsets.symmetric(horizontal: value);

  /// CustomPadding with symmetric vertical padding.
  CustomPadding.vertical(double value, {super.key, required this.child})
      : padding = EdgeInsets.symmetric(vertical: value);

  /// CustomPadding with individual side padding.
  CustomPadding.only({
    super.key,
    double left = 0.0,
    double top = 0.0,
    double right = 0.0,
    double bottom = 0.0,
    required this.child,
  }) : padding = EdgeInsets.only(
          left: left,
          top: top,
          right: right,
          bottom: bottom,
        );

  // ── Pre-configured factories using AppSpacing tokens ──

  /// Padding of xxxs (2.0) on all sides.
  const CustomPadding.allXxxs({super.key, required this.child})
      : padding = AppSpacing.allXxxs;

  /// Padding of xxs (4.0) on all sides.
  const CustomPadding.allXxs({super.key, required this.child})
      : padding = AppSpacing.allXxs;

  /// Padding of xs (8.0) on all sides.
  const CustomPadding.allXs({super.key, required this.child})
      : padding = AppSpacing.allXs;

  /// Padding of sm (12.0) on all sides.
  const CustomPadding.allSm({super.key, required this.child})
      : padding = AppSpacing.allSm;

  /// Padding of md (16.0) on all sides.
  const CustomPadding.allMd({super.key, required this.child})
      : padding = AppSpacing.allMd;

  /// Padding of lg (24.0) on all sides.
  const CustomPadding.allLg({super.key, required this.child})
      : padding = AppSpacing.allLg;

  /// Padding of xl (32.0) on all sides.
  const CustomPadding.allXl({super.key, required this.child})
      : padding = AppSpacing.allXl;

  /// Padding of xxl (48.0) on all sides.
  const CustomPadding.allXxl({super.key, required this.child})
      : padding = AppSpacing.allXxl;

  /// Symmetric horizontal padding of xxs (4.0).
  const CustomPadding.horizontalXxs({super.key, required this.child})
      : padding = AppSpacing.horizXxs;

  /// Symmetric horizontal padding of xs (8.0).
  const CustomPadding.horizontalXs({super.key, required this.child})
      : padding = AppSpacing.horizXs;

  /// Symmetric horizontal padding of sm (12.0).
  const CustomPadding.horizontalSm({super.key, required this.child})
      : padding = AppSpacing.horizSm;

  /// Symmetric horizontal padding of md (16.0).
  const CustomPadding.horizontalMd({super.key, required this.child})
      : padding = AppSpacing.horizMd;

  /// Symmetric horizontal padding of lg (24.0).
  const CustomPadding.horizontalLg({super.key, required this.child})
      : padding = AppSpacing.horizLg;

  /// Symmetric vertical padding of xxs (4.0).
  const CustomPadding.verticalXxs({super.key, required this.child})
      : padding = AppSpacing.vertXxs;

  /// Symmetric vertical padding of xs (8.0).
  const CustomPadding.verticalXs({super.key, required this.child})
      : padding = AppSpacing.vertXs;

  /// Symmetric vertical padding of sm (12.0).
  const CustomPadding.verticalSm({super.key, required this.child})
      : padding = AppSpacing.vertSm;

  /// Symmetric vertical padding of md (16.0).
  const CustomPadding.verticalMd({super.key, required this.child})
      : padding = AppSpacing.vertMd;

  /// Symmetric vertical padding of lg (24.0).
  const CustomPadding.verticalLg({super.key, required this.child})
      : padding = AppSpacing.vertLg;

  /// Standard page padding of 16.0 on all sides.
  const CustomPadding.pageAll({super.key, required this.child})
      : padding = AppSpacing.pagePaddingAll;

  /// Standard horizontal page padding of 16.0.
  const CustomPadding.pageHorizontal({super.key, required this.child})
      : padding = AppSpacing.pagePaddingH;

  /// Standard horizontal (16.0) & vertical (16.0) page padding.
  const CustomPadding.pageHV({super.key, required this.child})
      : padding = AppSpacing.pagePaddingHV;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: child,
    );
  }
}

/// A semantic layout widget that wraps [SizedBox] with pre-configured
/// constructor factories tied to vertical and horizontal [AppSpacing] tokens.
class CustomSizedBox extends StatelessWidget {
  /// The width of this box.
  final double? width;

  /// The height of this box.
  final double? height;

  /// The widget below this widget in the tree.
  final Widget? child;

  /// Default constructor for custom/ad-hoc sizing.
  const CustomSizedBox({
    super.key,
    this.width,
    this.height,
    this.child,
  });

  // ── Pre-configured vertical height factories ──

  /// SizedBox with height set to xxxs (2.0)
  const CustomSizedBox.vXxxs({super.key, this.child})
      : height = AppSpacing.xxxs,
        width = null;

  /// SizedBox with height set to xxs (4.0)
  const CustomSizedBox.vXxs({super.key, this.child})
      : height = AppSpacing.xxs,
        width = null;

  /// SizedBox with height set to xs (8.0)
  const CustomSizedBox.vXs({super.key, this.child})
      : height = AppSpacing.xs,
        width = null;

  /// SizedBox with height set to sm (12.0)
  const CustomSizedBox.vSm({super.key, this.child})
      : height = AppSpacing.sm,
        width = null;

  /// SizedBox with height set to md (16.0)
  const CustomSizedBox.vMd({super.key, this.child})
      : height = AppSpacing.md,
        width = null;

  /// SizedBox with height set to lg (24.0)
  const CustomSizedBox.vLg({super.key, this.child})
      : height = AppSpacing.lg,
        width = null;

  /// SizedBox with height set to xl (32.0)
  const CustomSizedBox.vXl({super.key, this.child})
      : height = AppSpacing.xl,
        width = null;

  /// SizedBox with height set to xxl (48.0)
  const CustomSizedBox.vXxl({super.key, this.child})
      : height = AppSpacing.xxl,
        width = null;

  /// SizedBox with height set to xxxl (64.0)
  const CustomSizedBox.vXxxl({super.key, this.child})
      : height = AppSpacing.xxxl,
        width = null;

  /// SizedBox with height set to sectionGap (24.0)
  const CustomSizedBox.vSectionGap({super.key, this.child})
      : height = AppSpacing.sectionGap,
        width = null;

  /// SizedBox with height set to fieldGap (16.0)
  const CustomSizedBox.vFieldGap({super.key, this.child})
      : height = AppSpacing.fieldGap,
        width = null;

  /// SizedBox with height set to itemGap (12.0)
  const CustomSizedBox.vItemGap({super.key, this.child})
      : height = AppSpacing.itemGap,
        width = null;

  // ── Pre-configured horizontal width factories ──

  /// SizedBox with width set to xxxs (2.0)
  const CustomSizedBox.hXxxs({super.key, this.child})
      : width = AppSpacing.xxxs,
        height = null;

  /// SizedBox with width set to xxs (4.0)
  const CustomSizedBox.hXxs({super.key, this.child})
      : width = AppSpacing.xxs,
        height = null;

  /// SizedBox with width set to xs (8.0)
  const CustomSizedBox.hXs({super.key, this.child})
      : width = AppSpacing.xs,
        height = null;

  /// SizedBox with width set to sm (12.0)
  const CustomSizedBox.hSm({super.key, this.child})
      : width = AppSpacing.sm,
        height = null;

  /// SizedBox with width set to md (16.0)
  const CustomSizedBox.hMd({super.key, this.child})
      : width = AppSpacing.md,
        height = null;

  /// SizedBox with width set to lg (24.0)
  const CustomSizedBox.hLg({super.key, this.child})
      : width = AppSpacing.lg,
        height = null;

  /// SizedBox with width set to xl (32.0)
  const CustomSizedBox.hXl({super.key, this.child})
      : width = AppSpacing.xl,
        height = null;

  /// SizedBox with width set to xxl (48.0)
  const CustomSizedBox.hXxl({super.key, this.child})
      : width = AppSpacing.xxl,
        height = null;

  /// SizedBox with width set to xxxl (64.0)
  const CustomSizedBox.hXxxl({super.key, this.child})
      : width = AppSpacing.xxxl,
        height = null;

  /// CustomSizedBox with square dimensions.
  const CustomSizedBox.square(double size, {super.key, this.child})
      : width = size,
        height = size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: child,
    );
  }
}
