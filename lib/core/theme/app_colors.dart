import 'package:flutter/material.dart';

/// Raw color primitives, grouped by the theme (light/dark) they belong to.
/// Widgets should never reference these directly — go through
/// [AppColorScheme] (`context.colors`) so colors flip with the active
/// brightness. This file exists only to name the literals in one place.
abstract final class AppColors {
  // Light theme
  static const Color primaryLight = Color(0xFF0E7440);
  static const Color backgroundLight = Color(0xFFF7F7F5);
  static const Color surfaceLight = Colors.white;
  static const Color textPrimaryLight = Colors.black;
  static const Color textSecondaryLight = Colors.blueGrey;
  static const Color textTertiaryLight = Color(0xFF9AA5A1);
  static const Color shadowLight = Color(0x1F000000);
  static const Color errorLight = Color(0xFFD92D20);

  // Dark theme
  static const Color primaryDark = Color(0xFF2FA866);
  static const Color backgroundDark = Color(0xFF101410);
  static const Color surfaceDark = Color(0xFF1B211C);
  static const Color textPrimaryDark = Colors.white;
  static const Color textSecondaryDark = Color(0xFFAEB8B3);
  static const Color textTertiaryDark = Color(0xFF7C8781);
  static const Color shadowDark = Color(0x3F000000);
  static const Color errorDark = Color(0xFFF04438);

  // Shared across both themes
  static const Color badge = Colors.amber;
  static const Color badgeText = Colors.black;
}
