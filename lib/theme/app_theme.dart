import 'package:flutter/material.dart';

class AppTheme {
  static final lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: Color(0xFF0B3C5D)),
    scaffoldBackgroundColor: Color(0xFFF7F9FB),
    appBarTheme: AppBarTheme(
      elevation: 0,
      backgroundColor: Colors.transparent,
      foregroundColor: Colors.black,
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
    ),
  );

  static final darkTheme = ThemeData.dark().copyWith(
    primaryColor: Color(0xFF9BC1BC),
    scaffoldBackgroundColor: Color(0xFF0B1220),
    cardTheme: CardThemeData(
      color: Color(0xFF0F1724),
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
    ),
  );
}
