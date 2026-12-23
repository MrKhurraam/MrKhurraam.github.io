import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Refined Design System:
/// - Outfit (smooth, modern geometric display headings) + Manrope (silky, legible body)
/// - Default Light Mode: Crisp Alabaster + Pure White + Deep Teal (#0D9488)
/// - Optional Dark Mode: Deep Slate-Carbon + Elevated Slate + Vibrant Teal (#2DD4BF)
class AppColors {
  AppColors._();

  // Dark Mode — Deep Slate-Carbon
  static const Color darkBg = Color(0xFF0B0F17);
  static const Color darkSurface = Color(0xFF121826);
  static const Color darkSurfaceElevated = Color(0xFF1A2234);
  static const Color darkBorder = Color(0xFF232E42);
  static const Color darkTextPrimary = Color(0xFFF8FAFC);
  static const Color darkTextSecondary = Color(0xFFCBD5E1);
  static const Color darkTextMuted = Color(0xFF94A3B8);

  // Light Mode — Crisp Alabaster
  static const Color lightBg = Color(0xFFF8FAFC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceElevated = Color(0xFFF1F5F9);
  static const Color lightBorder = Color(0xFFE2E8F0);
  static const Color lightTextPrimary = Color(0xFF0F172A);
  static const Color lightTextSecondary = Color(0xFF334155);
  static const Color lightTextMuted = Color(0xFF64748B);

  // Signature Brand Accents
  static const Color primary = Color(0xFF2DD4BF);
  static const Color primaryDeep = Color(0xFF0D9488);
  static const Color secondary = Color(0xFF3B82F6);
  static const Color accentGold = Color(0xFFF59E0B);
  static const Color accentRose = Color(0xFFF43F5E);
  static const Color whatsapp = Color(0xFF25D366);
}

class AppTheme {
  AppTheme._();

  static ThemeData darkTheme() {
    final baseText = GoogleFonts.manropeTextTheme(
      ThemeData.dark().textTheme,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.darkBg,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primary,
        secondary: AppColors.secondary,
        tertiary: AppColors.accentGold,
        surface: AppColors.darkSurface,
        onPrimary: AppColors.darkBg,
        onSecondary: Colors.white,
        onSurface: AppColors.darkTextPrimary,
        outline: AppColors.darkBorder,
      ),
      textTheme: _buildTextTheme(
        baseText,
        AppColors.darkTextPrimary,
        AppColors.darkTextSecondary,
      ),
      dividerColor: AppColors.darkBorder,
      cardColor: AppColors.darkSurface,
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.darkSurfaceElevated,
        contentTextStyle: GoogleFonts.manrope(
          color: AppColors.darkTextPrimary,
          fontWeight: FontWeight.w500,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: const BorderSide(color: AppColors.primary, width: 1),
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  static ThemeData lightTheme() {
    final baseText = GoogleFonts.manropeTextTheme(
      ThemeData.light().textTheme,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.lightBg,
      colorScheme: const ColorScheme.light(
        primary: AppColors.primaryDeep,
        secondary: Color(0xFF2563EB),
        tertiary: Color(0xFFD97706),
        surface: AppColors.lightSurface,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: AppColors.lightTextPrimary,
        outline: AppColors.lightBorder,
      ),
      textTheme: _buildTextTheme(
        baseText,
        AppColors.lightTextPrimary,
        AppColors.lightTextSecondary,
      ),
      dividerColor: AppColors.lightBorder,
      cardColor: AppColors.lightSurface,
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.lightTextPrimary,
        contentTextStyle: GoogleFonts.manrope(
          color: Colors.white,
          fontWeight: FontWeight.w500,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  static TextTheme _buildTextTheme(
    TextTheme base,
    Color primaryColor,
    Color secondaryColor,
  ) {
    return base.copyWith(
      displayLarge: GoogleFonts.outfit(
        fontSize: 54,
        fontWeight: FontWeight.w700,
        height: 1.1,
        letterSpacing: -0.6,
        color: primaryColor,
      ),
      displayMedium: GoogleFonts.outfit(
        fontSize: 36,
        fontWeight: FontWeight.w700,
        height: 1.18,
        letterSpacing: -0.4,
        color: primaryColor,
      ),
      headlineMedium: GoogleFonts.outfit(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        height: 1.25,
        letterSpacing: -0.2,
        color: primaryColor,
      ),
      titleLarge: GoogleFonts.outfit(
        fontSize: 19,
        fontWeight: FontWeight.w600,
        color: primaryColor,
      ),
      titleMedium: GoogleFonts.manrope(
        fontSize: 15,
        fontWeight: FontWeight.w700,
        color: primaryColor,
      ),
      bodyLarge: GoogleFonts.manrope(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 1.65,
        color: secondaryColor,
      ),
      bodyMedium: GoogleFonts.manrope(
        fontSize: 14.5,
        fontWeight: FontWeight.w400,
        height: 1.6,
        color: secondaryColor,
      ),
      labelLarge: GoogleFonts.manrope(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: primaryColor,
      ),
    );
  }

  static TextStyle mono({
    double fontSize = 12.5,
    FontWeight fontWeight = FontWeight.w600,
    Color? color,
    double? height,
    double? letterSpacing,
  }) {
    return GoogleFonts.manrope(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }
}

extension PortfolioThemeContext on BuildContext {
  bool get isDark => Theme.of(this).brightness == Brightness.dark;
  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get texts => Theme.of(this).textTheme;

  Color get bgColor => isDark ? AppColors.darkBg : AppColors.lightBg;
  Color get surfaceColor =>
      isDark ? AppColors.darkSurface : AppColors.lightSurface;
  Color get elevatedSurface =>
      isDark ? AppColors.darkSurfaceElevated : AppColors.lightSurfaceElevated;
  Color get borderColor =>
      isDark ? AppColors.darkBorder : AppColors.lightBorder;
  Color get primaryText =>
      isDark ? AppColors.darkTextPrimary : AppColors.lightTextPrimary;
  Color get secondaryText =>
      isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;
  Color get mutedText =>
      isDark ? AppColors.darkTextMuted : AppColors.lightTextMuted;
}
