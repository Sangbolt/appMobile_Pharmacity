import 'package:flutter/material.dart';

ThemeData buildAppTheme() {
  const primary = Color(0xFF1E88E5); // xanh dương
  const background = Color(0xFFF5F7FB); // nền sáng

  // Dùng surface thay cho background (theo Flutter mới)
  final colorScheme = ColorScheme.fromSeed(
    seedColor: primary,
    surface: background,
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    primaryColor: primary,
    scaffoldBackgroundColor: background,
    appBarTheme: const AppBarTheme(
      elevation: 0,
      centerTitle: true,
      backgroundColor: Colors.white,
      foregroundColor: primary,
    ),
    // Flutter 3.2x+: dùng CardThemeData thay vì CardTheme
    cardTheme: CardThemeData(
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      filled: true,
      fillColor: Colors.white,
    ),
  );
}
