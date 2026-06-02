import 'package:flutter/material.dart';

/// Semantic color tokens for light and dark themes.
///
/// Uses HSL-tuned colors for a premium, harmonious palette.
class AppColors {
  AppColors._();

  // ══════════════════════════════════════════════
  //  LIGHT THEME COLORS
  // ══════════════════════════════════════════════

  // ── Primary ──
  static const Color primary = Color(0xFF2563EB); // Blue 600
  static const Color primaryLight = Color(0xFF60A5FA); // Blue 400
  static const Color primaryDark = Color(0xFF1D4ED8); // Blue 700
  static const Color primaryContainer = Color(0xFFDBEAFE); // Blue 100
  static const Color onPrimary = Color(0xFFFFFFFF);

  // ── Secondary ──
  static const Color secondary = Color(0xFF7C3AED); // Violet 600
  static const Color secondaryLight = Color(0xFFA78BFA); // Violet 400
  static const Color secondaryDark = Color(0xFF6D28D9); // Violet 700
  static const Color secondaryContainer = Color(0xFFEDE9FE); // Violet 100
  static const Color onSecondary = Color(0xFFFFFFFF);

  // ── Tertiary ──
  static const Color tertiary = Color(0xFF0891B2); // Cyan 600
  static const Color tertiaryContainer = Color(0xFFCFFAFE); // Cyan 100

  // ── Surface & Background ──
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF8FAFC);
  static const Color background = Color(0xFFF1F5F9);
  static const Color scaffoldBackground = Color(0xFFF8FAFC);
  static const Color cardBackground = Color(0xFFFFFFFF);

  // ── Text ──
  static const Color textPrimary = Color(0xFF0F172A); // Slate 900
  static const Color textSecondary = Color(0xFF475569); // Slate 600
  static const Color textTertiary = Color(0xFF94A3B8); // Slate 400
  static const Color textDisabled = Color(0xFFCBD5E1); // Slate 300
  static const Color textOnPrimary = Color(0xFFFFFFFF);
  static const Color textHint = Color(0xFF94A3B8);

  // ── Borders & Dividers ──
  static const Color border = Color(0xFFE2E8F0); // Slate 200
  static const Color borderLight = Color(0xFFF1F5F9); // Slate 100
  static const Color divider = Color(0xFFE2E8F0);
  static const Color outline = Color(0xFFCBD5E1);

  // ── Status Colors ──
  static const Color success = Color(0xFF16A34A); // Green 600
  static const Color successLight = Color(0xFFDCFCE7); // Green 100
  static const Color warning = Color(0xFFD97706); // Amber 600
  static const Color warningLight = Color(0xFFFEF3C7); // Amber 100
  static const Color error = Color(0xFFDC2626); // Red 600
  static const Color errorLight = Color(0xFFFEE2E2); // Red 100
  static const Color info = Color(0xFF2563EB); // Blue 600
  static const Color infoLight = Color(0xFFDBEAFE); // Blue 100

  // ── Icon ──
  static const Color icon = Color(0xFF64748B); // Slate 500
  static const Color iconSecondary = Color(0xFF94A3B8);

  // ── Miscellaneous ──
  static const Color shadow = Color(0x1A000000);
  static const Color overlay = Color(0x80000000);
  static const Color shimmerBase = Color(0xFFE2E8F0);
  static const Color shimmerHighlight = Color(0xFFF8FAFC);
  static const Color inputFill = Color(0xFFF8FAFC);
  static const Color disabledBackground = Color(0xFFF1F5F9);

  // ── Warm Surface (parchment-like warm tones) ──
  static const Color warmSurface = Color(0xFFF9F7F1);
  static const Color warmTextPrimary = Color(0xFF2C2A27);
  static const Color darkWarmTextPrimary = Color(0xFFE2E0D9);
  static const Color warmTextDark = Color(0xFF1C1A17);

  // ══════════════════════════════════════════════
  //  DARK THEME COLORS
  // ══════════════════════════════════════════════

  static const Color darkPrimary = Color(0xFF60A5FA);
  static const Color darkPrimaryContainer = Color(0xFF1E3A5F);
  static const Color darkSecondary = Color(0xFFA78BFA);
  static const Color darkSecondaryContainer = Color(0xFF3B1F6E);

  static const Color darkSurface = Color(0xFF1E293B);
  static const Color darkSurfaceVariant = Color(0xFF334155);
  static const Color darkBackground = Color(0xFF0F172A);
  static const Color darkScaffoldBackground = Color(0xFF0F172A);
  static const Color darkCardBackground = Color(0xFF1E293B);

  static const Color darkTextPrimary = Color(0xFFF1F5F9);
  static const Color darkTextSecondary = Color(0xFF94A3B8);
  static const Color darkTextTertiary = Color(0xFF64748B);

  static const Color darkBorder = Color(0xFF334155);
  static const Color darkDivider = Color(0xFF334155);

  static const Color darkInputFill = Color(0xFF1E293B);
  static const Color darkShimmerBase = Color(0xFF334155);
  static const Color darkShimmerHighlight = Color(0xFF475569);

  // ══════════════════════════════════════════════
  //  GRADIENTS
  // ══════════════════════════════════════════════

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF2563EB), Color(0xFF7C3AED)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient successGradient = LinearGradient(
    colors: [Color(0xFF16A34A), Color(0xFF059669)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient warmGradient = LinearGradient(
    colors: [Color(0xFFF59E0B), Color(0xFFEF4444)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient darkGradient = LinearGradient(
    colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}

/// Extension to automatically adjust dynamic colors for optimal readability.
extension ColorReadableExtension on Color {
  /// Adjusts the color's lightness to guarantee excellent contrast in both themes.
  Color ensureReadable({required bool isDark}) {
    final hsl = HSLColor.fromColor(this);
    if (isDark) {
      // In dark mode: ensure lightness is at least 65% for readable pastel/light tones
      if (hsl.lightness < 0.65) {
        return hsl.withLightness(0.65).toColor();
      }
    } else {
      // In light mode: ensure lightness is at most 40% for strong, dark readable text/borders
      if (hsl.lightness > 0.40) {
        return hsl.withLightness(0.40).toColor();
      }
    }
    return this;
  }
}
