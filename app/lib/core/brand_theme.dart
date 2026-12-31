import 'package:flutter/material.dart';

import 'brand_colors.dart';

/// CoralX dark theme: Poppins display + Inter UI on deep-ocean surfaces.
abstract final class BrandTheme {
  static ThemeData get dark {
    const scheme = ColorScheme(
      brightness: Brightness.dark,
      primary: BrandColors.turquoise,
      onPrimary: BrandColors.abyss,
      primaryContainer: BrandColors.ocean,
      onPrimaryContainer: BrandColors.sand,
      secondary: BrandColors.coral,
      onSecondary: BrandColors.white,
      secondaryContainer: BrandColors.ocean,
      onSecondaryContainer: BrandColors.sand,
      surface: BrandColors.deepOcean,
      onSurface: BrandColors.sand,
      surfaceContainerHighest: BrandColors.ocean,
      onSurfaceVariant: BrandColors.mist,
      outline: BrandColors.oceanLight,
      outlineVariant: BrandColors.ocean,
      error: BrandColors.coralDeep,
      onError: BrandColors.white,
      scrim: BrandColors.abyss,
      shadow: BrandColors.abyss,
    );

    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: BrandColors.abyss,
      fontFamily: 'Inter',
      fontFamilyFallback: const ['Poppins', 'sans-serif'],
    );

    return base.copyWith(
      textTheme: base.textTheme
          .apply(
            bodyColor: BrandColors.sand,
            displayColor: BrandColors.sand,
          )
          .copyWith(
            headlineLarge: const TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w700,
              color: BrandColors.sand,
            ),
            headlineMedium: const TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              color: BrandColors.sand,
            ),
            titleLarge: const TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              color: BrandColors.sand,
            ),
            titleMedium: const TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              color: BrandColors.sand,
            ),
            labelSmall: const TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              letterSpacing: 2.2,
              color: BrandColors.turquoise,
            ),
          ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: BrandColors.sand,
        titleTextStyle: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: BrandColors.sand,
        ),
        iconTheme: IconThemeData(color: BrandColors.sand),
      ),
      cardTheme: CardThemeData(
        color: BrandColors.deepOcean,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: BrandColors.ocean),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: BrandColors.deepOcean,
        selectedColor: BrandColors.turquoise,
        disabledColor: BrandColors.deepOcean,
        side: const BorderSide(color: BrandColors.oceanLight),
        labelStyle: const TextStyle(color: BrandColors.sand),
        secondaryLabelStyle: const TextStyle(color: BrandColors.abyss),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: BrandColors.turquoise,
          foregroundColor: BrandColors.abyss,
          textStyle: const TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w600,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          minimumSize: const Size.fromHeight(52),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: BrandColors.turquoise,
          side: const BorderSide(color: BrandColors.turquoise),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          minimumSize: const Size.fromHeight(52),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: BrandColors.deepOcean,
        hintStyle: const TextStyle(color: BrandColors.mist),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: BrandColors.ocean),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: BrandColors.ocean),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: BrandColors.turquoise, width: 1.6),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: BrandColors.deepOcean,
        indicatorColor: BrandColors.turquoise.withValues(alpha: 0.18),
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected)
                ? BrandColors.turquoise
                : BrandColors.mist,
          ),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => TextStyle(
            fontFamily: 'Inter',
            fontSize: 12,
            color: states.contains(WidgetState.selected)
                ? BrandColors.sand
                : BrandColors.mist,
          ),
        ),
      ),
      dividerTheme: const DividerThemeData(color: BrandColors.ocean, thickness: 1),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: BrandColors.ocean,
        contentTextStyle: const TextStyle(color: BrandColors.sand),
        actionTextColor: BrandColors.turquoise,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
