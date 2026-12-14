import 'package:flutter/material.dart';

import 'app_color_scheme.dart';

abstract final class AppTheme {
  static ThemeData get light => ThemeData(
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColorScheme.light.primary,
      brightness: Brightness.light,
    ),
    scaffoldBackgroundColor: AppColorScheme.light.background,
    extensions: const [AppColorScheme.light],
  );

  static ThemeData get dark => ThemeData(
    brightness: Brightness.dark,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColorScheme.dark.primary,
      brightness: Brightness.dark,
    ),
    scaffoldBackgroundColor: AppColorScheme.dark.background,
    extensions: const [AppColorScheme.dark],
  );
}
