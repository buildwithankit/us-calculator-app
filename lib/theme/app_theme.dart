import 'package:flutter/material.dart';

class AppTheme {
  // Common visual constants
  static const double _displayLargeSize = 72.0;
  static const double _displayMediumSize = 48.0;

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF37474F), // Blue Grey
        brightness: Brightness.light,
        surface: const Color(0xFFF8F9FA),
        onSurface: const Color(0xFF1E1E1E),
      ),
      scaffoldBackgroundColor: const Color(0xFFF8F9FA),
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontSize: _displayLargeSize,
          fontWeight: FontWeight.w300,
          letterSpacing: -1.5,
        ),
        displayMedium: TextStyle(
          fontSize: _displayMediumSize,
          fontWeight: FontWeight.w300,
          letterSpacing: -0.5,
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF37474F), // Blue Grey
        brightness: Brightness.dark,
        surface: const Color(0xFF121212),
        onSurface: const Color(0xFFE0E0E0),
      ),
      scaffoldBackgroundColor: const Color(0xFF000000), // True black for OLED
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontSize: _displayLargeSize,
          fontWeight: FontWeight.w300,
          letterSpacing: -1.5,
        ),
        displayMedium: TextStyle(
          fontSize: _displayMediumSize,
          fontWeight: FontWeight.w300,
          letterSpacing: -0.5,
        ),
      ),
    );
  }
}
