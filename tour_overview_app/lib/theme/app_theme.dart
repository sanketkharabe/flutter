import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Colors (Dark Theme)
  static const Color background = Color(0xFF0E1419);
  static const Color surface = Color(0xFF1A2330);
  static const Color surfaceElevated = Color(0xFF22303F);
  static const Color divider = Color(0xFF2C3A4A);
  static const Color textPrimary = Color(0xFFF2F8FB);
  static const Color textSecondary = Color(0xFFBED0D8);
  static const Color textTertiary = Color(0xFF7D949F);
  static const Color primary = Color(0xFF3B82F6);
  static const Color success = Color(0xFF4ADE80);
  static const Color warning = Color(0xFFFFB547);
  static const Color error = Color(0xFFFF4D7E);
  static const Color info = Color(0xFF22D3EE);
  static const Color gold = Color(0xFFFFD700);
  static const Color accentPurple = Color(0xFFA855F7);

  // Spacing Scale
  static const double spacingXxs = 2.0;
  static const double spacingXs = 4.0;
  static const double spacingSm = 8.0;
  static const double spacingMs = 12.0;
  static const double spacingMd = 16.0;
  static const double spacingLg = 24.0;
  static const double spacingXl = 32.0;
  static const double spacingXxl = 48.0;

  // Radius Scale
  static const double radiusSm = 6.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 20.0;
  static const double radiusXl = 28.0;
  static const double radiusRound = 100.0;

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: background,
      colorScheme: const ColorScheme.dark(
        primary: primary,
        surface: surface,
        error: error,
        background: background,
      ),
      textTheme: TextTheme(
        displayLarge: GoogleFonts.oswald(
            fontSize: 56, fontWeight: FontWeight.bold, color: textPrimary),
        displayMedium: GoogleFonts.oswald(
            fontSize: 32, fontWeight: FontWeight.w600, color: textPrimary),
        headlineLarge: GoogleFonts.oswald(
            fontSize: 22, fontWeight: FontWeight.w600, color: textPrimary),
        headlineMedium: GoogleFonts.oswald(
            fontSize: 18, fontWeight: FontWeight.w600, color: textPrimary),
        bodyLarge: GoogleFonts.manrope(
            fontSize: 16, fontWeight: FontWeight.normal, color: textPrimary),
        bodyMedium: GoogleFonts.manrope(
            fontSize: 14, fontWeight: FontWeight.normal, color: textSecondary),
        bodySmall: GoogleFonts.manrope(
            fontSize: 12, fontWeight: FontWeight.normal, color: textTertiary),
        labelSmall: GoogleFonts.manrope(
            fontSize: 11, fontWeight: FontWeight.bold, color: textSecondary), // Overline
      ),
      dividerColor: divider,
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          side: const BorderSide(color: divider, width: 1),
        ),
      ),
    );
  }

  // Helper for JetBrains Mono style
  static TextStyle monoStyle(double fontSize, Color color, {FontWeight fontWeight = FontWeight.normal}) {
    return GoogleFonts.jetBrainsMono(
      fontSize: fontSize,
      color: color,
      fontWeight: fontWeight,
    );
  }

  // Glassmorphism decoration helper
  static BoxDecoration get glassDecoration {
    return BoxDecoration(
      color: surface.withOpacity(0.7),
      borderRadius: BorderRadius.circular(radiusLg),
      border: Border.all(color: divider, width: 1),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.2),
          blurRadius: 8,
          offset: const Offset(0, 4),
        )
      ],
    );
  }
}
