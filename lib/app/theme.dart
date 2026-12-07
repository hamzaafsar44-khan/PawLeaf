import 'package:flutter/material.dart';

class PawLeafColors {
  static const primary = Color(0xFF252525);
  static const background = Color(0xFFFFFFFF);
  static const surface = Color(0xFFF3F3F3);
  static const border = Color(0xFFD0D0D0);
  static const secondaryText = Color(0xFF777777);
  static const error = Color(0xFFB83D3D);
}

final ThemeData pawLeafTheme = ThemeData(
  useMaterial3: true,
  scaffoldBackgroundColor: PawLeafColors.background,

  colorScheme: ColorScheme.fromSeed(
    seedColor: PawLeafColors.primary,
    primary: PawLeafColors.primary,
    surface: PawLeafColors.background,
    error: PawLeafColors.error,
  ),

  appBarTheme: const AppBarTheme(
    backgroundColor: PawLeafColors.background,
    foregroundColor: PawLeafColors.primary,
    elevation: 0,
  ),

  cardTheme: CardThemeData(
    color: Colors.white,
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
      side: const BorderSide(color: PawLeafColors.border),
    ),
  ),

  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: PawLeafColors.border),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: PawLeafColors.border),
    ),
  ),

  filledButtonTheme: FilledButtonThemeData(
    style: FilledButton.styleFrom(
      backgroundColor: PawLeafColors.primary,
      foregroundColor: Colors.white,
    ),
  ),
);
