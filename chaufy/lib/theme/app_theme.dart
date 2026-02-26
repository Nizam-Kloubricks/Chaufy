import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color bg = Color(0xFF080808);
  static const Color surface = Color(0xFF0F0F0F);
  static const Color card = Color(0xFF161616);
  static const Color border = Color(0xFF242424);
  static const Color accent = Color(0xFFCCFF00); // Radium Yellow
  static const Color accentDim = Color(0x22CCFF00);
  static const Color red = Color(0xFFFF1A1A); // Red highlight
  static const Color redDim = Color(0x22FF1A1A);
  static const Color text = Color(0xFFF5F5F5);
  static const Color muted = Color(0xFF666666);
  static const Color darkAccent = Color(0xFF5A7A00);
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
}

class AppTheme {
  static ThemeData get dark => ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.bg,
        colorScheme: const ColorScheme.dark(
          background: AppColors.bg,
          surface: AppColors.surface,
          primary: AppColors.accent,
          secondary: AppColors.red,
          onPrimary: AppColors.black,
          onSecondary: AppColors.white,
          onBackground: AppColors.text,
          onSurface: AppColors.text,
        ),
        textTheme: GoogleFonts.spaceGroteskTextTheme().apply(
          bodyColor: AppColors.text,
          displayColor: AppColors.text,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.bg,
          elevation: 0,
          iconTheme: IconThemeData(color: AppColors.text),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.accent,
            foregroundColor: AppColors.black,
            minimumSize: const Size(double.infinity, 56),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            textStyle: GoogleFonts.spaceGrotesk(
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppColors.card,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: AppColors.border, width: 1.5),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: AppColors.border, width: 1.5),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: AppColors.accent, width: 1.5),
          ),
          labelStyle: const TextStyle(color: AppColors.muted),
          hintStyle: const TextStyle(color: AppColors.muted),
        ),
      );
}
