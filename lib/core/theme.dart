import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppPalette {
  static const background = Color(0xFFF8F9FA);
  static const primaryStart = Color(0xFF667EEA);
  static const primaryEnd = Color(0xFF764BA2);
  static const secondaryStart = Color(0xFFF093FB);
  static const secondaryEnd = Color(0xFFF5576C);
  static const accentStart = Color(0xFF4FACFE);
  static const accentEnd = Color(0xFF00F2FE);
  static const textPrimary = Color(0xFF2D3748);
  static const textSecondary = Color(0xFF718096);
}

Gradient get primaryGradient => const LinearGradient(
      colors: [AppPalette.primaryStart, AppPalette.primaryEnd],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );

Gradient get secondaryGradient => const LinearGradient(
      colors: [AppPalette.secondaryStart, AppPalette.secondaryEnd],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );

Gradient get accentGradient => const LinearGradient(
      colors: [AppPalette.accentStart, AppPalette.accentEnd],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );

ThemeData buildModernTheme() {
  final baseText = TextTheme(
    headlineLarge: GoogleFonts.poppins(
      fontSize: 28,
      fontWeight: FontWeight.w700,
      color: AppPalette.textPrimary,
    ),
    headlineMedium: GoogleFonts.poppins(
      fontSize: 22,
      fontWeight: FontWeight.w600,
      color: AppPalette.textPrimary,
    ),
    titleMedium: GoogleFonts.inter(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      color: AppPalette.textPrimary,
    ),
    bodyMedium: GoogleFonts.inter(
      fontSize: 16,
      color: AppPalette.textPrimary,
    ),
    bodySmall: GoogleFonts.inter(
      fontSize: 14,
      color: AppPalette.textSecondary,
    ),
  );

  final colorScheme = ColorScheme.fromSeed(
    seedColor: AppPalette.primaryStart,
    primary: AppPalette.primaryStart,
    secondary: AppPalette.secondaryStart,
    tertiary: AppPalette.accentStart,
    surface: Colors.white,
  ).copyWith(
    surface: Colors.white,
    surfaceContainer: Colors.white,
  );

  return ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppPalette.background,
    useMaterial3: true,
    colorScheme: colorScheme,
    textTheme: baseText,
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        TargetPlatform.android: CupertinoPageTransitionsBuilder(),
        TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
      },
    ),
    cardTheme: CardThemeData(
      color: Colors.white.withValues(alpha: 0.88),
      elevation: 12,
      shadowColor: Colors.black.withValues(alpha: 0.08),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white.withValues(alpha: 0.65),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.1)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.05)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppPalette.primaryStart, width: 1.5),
      ),
      floatingLabelStyle: const TextStyle(color: AppPalette.primaryStart),
      labelStyle: const TextStyle(color: AppPalette.textSecondary),
    ),
    appBarTheme: const AppBarTheme(
      elevation: 0,
      backgroundColor: Colors.transparent,
      scrolledUnderElevation: 0,
      foregroundColor: AppPalette.textPrimary,
      centerTitle: false,
    ),
    snackBarTheme: const SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: AppPalette.textPrimary,
    ),
  );
}

