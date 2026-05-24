import 'package:flutter/material.dart';
import 'color_scheme.dart';

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: AppColorScheme.primaryDark,
        onPrimary: Colors.black,
        primaryContainer: Color(0xFF4A4458),
        onPrimaryContainer: Color(0xFFE8DEFF),
        secondary: AppColorScheme.secondaryDark,
        onSecondary: Colors.black,
        secondaryContainer: Color(0xFF005046),
        onSecondaryContainer: Color(0xFF64FFDA),
        tertiary: AppColorScheme.tertiaryDark,
        onTertiary: Colors.black,
        tertiaryContainer: Color(0xFF6D4C00),
        onTertiaryContainer: Color(0xFFFFD54F),
        error: AppColorScheme.errorDark,
        onError: Colors.black,
        errorContainer: Color(0xFF5C0000),
        onErrorContainer: Color(0xFFFFCDD2),
        surface: AppColorScheme.surfaceDark,
        onSurface: AppColorScheme.onSurfaceDark,
        surfaceContainerHighest: AppColorScheme.surfaceVariantDark,
        onSurfaceVariant: AppColorScheme.onSurfaceVariantDark,
        outline: Color(0xFF49454F),
        outlineVariant: Color(0xFF49454F),
        shadow: Colors.black,
        scrim: Colors.black,
        inverseSurface: Color(0xFFE0E0E0),
        onInverseSurface: Color(0xFF121212),
        inversePrimary: AppColorScheme.primaryLight,
        surfaceTint: AppColorScheme.primaryDark,
      ),
      scaffoldBackgroundColor: AppColorScheme.backgroundDark,
      cardTheme: CardThemeData(
        color: AppColorScheme.surfaceContainerDark,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        backgroundColor: AppColorScheme.surfaceDark,
        foregroundColor: AppColorScheme.onSurfaceDark,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColorScheme.surfaceDark,
        selectedItemColor: AppColorScheme.primaryDark,
        unselectedItemColor: AppColorScheme.onSurfaceVariantDark,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColorScheme.primaryDark,
        foregroundColor: Colors.black,
        elevation: 4,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColorScheme.primaryDark,
          foregroundColor: Colors.black,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColorScheme.surfaceVariantDark,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColorScheme.primaryDark, width: 2),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColorScheme.surfaceVariantDark,
        selectedColor: AppColorScheme.primaryDark,
        labelStyle: const TextStyle(color: AppColorScheme.onSurfaceDark),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColorScheme.surfaceContainerDark,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColorScheme.surfaceContainerDark,
        contentTextStyle: const TextStyle(color: AppColorScheme.onSurfaceDark),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        behavior: SnackBarBehavior.floating,
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: AppColorScheme.onSurfaceDark,
        ),
        displayMedium: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: AppColorScheme.onSurfaceDark,
        ),
        titleLarge: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppColorScheme.onSurfaceDark,
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          color: AppColorScheme.onSurfaceDark,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          color: AppColorScheme.onSurfaceVariantDark,
        ),
        labelLarge: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: AppColorScheme.primaryDark,
        ),
      ),
    );
  }
}
