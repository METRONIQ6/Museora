import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MuseoraColors {
  static const Color heritageBrown = Color(0xFF795548);
  static const Color antiqueGold = Color(0xFFC49A45);
  static const Color ivoryCream = Color(0xFFFAF6ED);
  static const Color terracotta = Color(0xFFB85C38);
  static const Color darkCharcoal = Color(0xFF252525);

  static const Color warmWhite = Color(0xFFFFFDF9);
  static const Color softSand = Color(0xFFF1E9D8);
  static const Color darkBg = Color(0xFF1A1512);
  static const Color darkCard = Color(0xFF261E1A);
  static const Color darkSurface = Color(0xFF322722);
}

class MuseoraTheme {
  static ThemeData lightTheme() {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: const ColorScheme.light(
        primary: MuseoraColors.heritageBrown,
        onPrimary: Colors.white,
        secondary: MuseoraColors.antiqueGold,
        onSecondary: MuseoraColors.darkCharcoal,
        tertiary: MuseoraColors.terracotta,
        onTertiary: Colors.white,
        surface: MuseoraColors.warmWhite,
        onSurface: MuseoraColors.darkCharcoal,
        surfaceContainerHighest: MuseoraColors.softSand,
      ),
      scaffoldBackgroundColor: MuseoraColors.ivoryCream,
    );

    return base.copyWith(
      textTheme: _buildTextTheme(base.textTheme, MuseoraColors.darkCharcoal),
      appBarTheme: AppBarTheme(
        backgroundColor: MuseoraColors.ivoryCream,
        foregroundColor: MuseoraColors.darkCharcoal,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.playfairDisplay(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: MuseoraColors.darkCharcoal,
        ),
      ),
      cardTheme: CardThemeData(
        color: MuseoraColors.warmWhite,
        elevation: 1.5,
        shadowColor: MuseoraColors.heritageBrown.withValues(alpha: 0.12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(
            color: MuseoraColors.antiqueGold.withValues(alpha: 0.25),
            width: 1,
          ),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: MuseoraColors.softSand,
        selectedColor: MuseoraColors.heritageBrown,
        labelStyle: GoogleFonts.inter(
          fontSize: 13,
          color: MuseoraColors.darkCharcoal,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: MuseoraColors.heritageBrown,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle:
              GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 15),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: MuseoraColors.warmWhite,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
              color: MuseoraColors.heritageBrown.withValues(alpha: 0.25)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
              color: MuseoraColors.heritageBrown.withValues(alpha: 0.2)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide:
              const BorderSide(color: MuseoraColors.heritageBrown, width: 1.6),
        ),
      ),
    );
  }

  static ThemeData darkTheme() {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: const ColorScheme.dark(
        primary: MuseoraColors.antiqueGold,
        onPrimary: MuseoraColors.darkCharcoal,
        secondary: MuseoraColors.terracotta,
        onSecondary: Colors.white,
        tertiary: MuseoraColors.antiqueGold,
        surface: MuseoraColors.darkCard,
        onSurface: MuseoraColors.ivoryCream,
        surfaceContainerHighest: MuseoraColors.darkSurface,
      ),
      scaffoldBackgroundColor: MuseoraColors.darkBg,
    );

    return base.copyWith(
      textTheme: _buildTextTheme(base.textTheme, MuseoraColors.ivoryCream),
      appBarTheme: AppBarTheme(
        backgroundColor: MuseoraColors.darkBg,
        foregroundColor: MuseoraColors.ivoryCream,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.playfairDisplay(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: MuseoraColors.ivoryCream,
        ),
      ),
      cardTheme: CardThemeData(
        color: MuseoraColors.darkCard,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(
            color: MuseoraColors.antiqueGold.withValues(alpha: 0.22),
            width: 1,
          ),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: MuseoraColors.antiqueGold,
          foregroundColor: MuseoraColors.darkCharcoal,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle:
              GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 15),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: MuseoraColors.darkSurface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
              color: MuseoraColors.antiqueGold.withValues(alpha: 0.3)),
        ),
      ),
    );
  }

  static TextTheme _buildTextTheme(TextTheme base, Color textColor) {
    return base.copyWith(
      displaySmall: GoogleFonts.playfairDisplay(
        fontSize: 28,
        height: 1.25,
        fontWeight: FontWeight.w700,
        color: textColor,
      ),
      headlineMedium: GoogleFonts.playfairDisplay(
        fontSize: 22,
        height: 1.25,
        fontWeight: FontWeight.w700,
        color: textColor,
      ),
      headlineSmall: GoogleFonts.playfairDisplay(
        fontSize: 19,
        height: 1.3,
        fontWeight: FontWeight.w600,
        color: textColor,
      ),
      titleLarge: GoogleFonts.playfairDisplay(
        fontSize: 17,
        height: 1.3,
        fontWeight: FontWeight.w600,
        color: textColor,
      ),
      titleMedium: GoogleFonts.inter(
        fontSize: 15,
        height: 1.35,
        fontWeight: FontWeight.w600,
        color: textColor,
      ),
      titleSmall: GoogleFonts.inter(
        fontSize: 14,
        height: 1.3,
        fontWeight: FontWeight.w600,
        color: textColor,
      ),
      bodyLarge: GoogleFonts.inter(
        fontSize: 15,
        height: 1.45,
        color: textColor,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: 13.5,
        height: 1.4,
        color: textColor.withValues(alpha: 0.88),
      ),
      bodySmall: GoogleFonts.inter(
        fontSize: 12,
        height: 1.35,
        color: textColor.withValues(alpha: 0.72),
      ),
      labelLarge: GoogleFonts.inter(
        fontSize: 13,
        height: 1.25,
        fontWeight: FontWeight.w600,
        color: textColor,
      ),
    );
  }
}
