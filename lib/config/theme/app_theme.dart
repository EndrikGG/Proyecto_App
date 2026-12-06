import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF101419),

    colorScheme: const ColorScheme.dark(
      primary: Color(0xFF2196F3),
      secondary: Color(0xFFFFC107),
      surface: Color(0xFF1C242D),
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF101419),
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: false,
    ),

    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: const Color(0xFF1C242D),
      indicatorColor: Colors.blue.withValues(alpha: 0.25),
      labelTextStyle: const WidgetStatePropertyAll(TextStyle(fontSize: 12)),
    ),
  );
}
