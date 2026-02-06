import 'package:flutter/material.dart';

class AbbruColors {
  static const Color primary = Color(0xFFFF6600); // Abbru Orange
  static const Color secondary = Color(0xFF003366); // Deep Blue
  static const Color accent = Color(0xFF28A745); // Success Green
  static const Color background = Color(0xFFF8F9FA);
  static const Color textDark = Color(0xFF212529);
  static const Color textLight = Color(0xFF6C757D);
}

class AbbruTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      primaryColor: AbbruColors.primary,
      scaffoldBackgroundColor: AbbruColors.background,
      colorScheme: ColorScheme.light(
        primary: AbbruColors.primary,
        secondary: AbbruColors.secondary,
        surface: Colors.white,
      ),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          color: AbbruColors.textDark,
          fontWeight: FontWeight.bold,
          fontSize: 24,
        ),
        bodyLarge: TextStyle(
          color: AbbruColors.textDark,
          fontSize: 16,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AbbruColors.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
    );
  }
}
