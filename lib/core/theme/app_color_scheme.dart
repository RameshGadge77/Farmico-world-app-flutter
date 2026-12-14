import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Theme-aware color tokens. Resolve these via `context.colors` wherever a
/// color needs to flip between light and dark — never read [AppColors]
/// directly from a widget.
class AppColorScheme extends ThemeExtension<AppColorScheme> {
  const AppColorScheme({
    required this.primary,
    required this.background,
    required this.surface,
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.badge,
    required this.badgeText,
    required this.shadow,
    required this.error,
  });

  final Color primary;
  final Color background;
  final Color surface;
  final Color textPrimary;
  final Color textSecondary;
  final Color textTertiary;
  final Color badge;
  final Color badgeText;
  final Color shadow;
  final Color error;

  Color primaryMuted({double alpha = 0.12}) => primary.withValues(alpha: alpha);

  static const light = AppColorScheme(
    primary: AppColors.primaryLight,
    background: AppColors.backgroundLight,
    surface: AppColors.surfaceLight,
    textPrimary: AppColors.textPrimaryLight,
    textSecondary: AppColors.textSecondaryLight,
    textTertiary: AppColors.textTertiaryLight,
    badge: AppColors.badge,
    badgeText: AppColors.badgeText,
    shadow: AppColors.shadowLight,
    error: AppColors.errorLight,
  );

  static const dark = AppColorScheme(
    primary: AppColors.primaryDark,
    background: AppColors.backgroundDark,
    surface: AppColors.surfaceDark,
    textPrimary: AppColors.textPrimaryDark,
    textSecondary: AppColors.textSecondaryDark,
    textTertiary: AppColors.textTertiaryDark,
    badge: AppColors.badge,
    badgeText: AppColors.badgeText,
    shadow: AppColors.shadowDark,
    error: AppColors.errorDark,
  );

  @override
  AppColorScheme copyWith({
    Color? primary,
    Color? background,
    Color? surface,
    Color? textPrimary,
    Color? textSecondary,
    Color? textTertiary,
    Color? badge,
    Color? badgeText,
    Color? shadow,
    Color? error,
  }) {
    return AppColorScheme(
      primary: primary ?? this.primary,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textTertiary: textTertiary ?? this.textTertiary,
      badge: badge ?? this.badge,
      badgeText: badgeText ?? this.badgeText,
      shadow: shadow ?? this.shadow,
      error: error ?? this.error,
    );
  }

  @override
  AppColorScheme lerp(ThemeExtension<AppColorScheme>? other, double t) {
    if (other is! AppColorScheme) return this;
    return AppColorScheme(
      primary: Color.lerp(primary, other.primary, t)!,
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textTertiary: Color.lerp(textTertiary, other.textTertiary, t)!,
      badge: Color.lerp(badge, other.badge, t)!,
      badgeText: Color.lerp(badgeText, other.badgeText, t)!,
      shadow: Color.lerp(shadow, other.shadow, t)!,
      error: Color.lerp(error, other.error, t)!,
    );
  }
}

extension AppColorSchemeX on BuildContext {
  AppColorScheme get colors => Theme.of(this).extension<AppColorScheme>()!;
}
