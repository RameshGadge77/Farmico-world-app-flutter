import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'app_color_scheme.dart';

/// Central text styles for the app. Never inline a [TextStyle] in a
/// widget — add a token here instead.
///
/// Every style is a function of [BuildContext] because the color baked
/// into it must flip with the active theme brightness (`context.colors`).
/// Set [_fontFamily] once a custom font is added under pubspec.yaml's
/// `flutter.fonts`; until then it stays null so text falls back to the
/// platform default instead of silently referencing a missing family.
abstract final class AppTextStyles {
  static const String? _fontFamily = null;

  // Headings
  static TextStyle headingXL(BuildContext context) => TextStyle(
    fontSize: 32.sp,
    fontWeight: FontWeight.w500,
    fontFamily: _fontFamily,
    color: context.colors.textPrimary,
  );

  static TextStyle headingL(BuildContext context) => TextStyle(
    fontSize: 24.sp,
    fontWeight: FontWeight.w500,
    fontFamily: _fontFamily,
    color: context.colors.textPrimary,
  );

  static TextStyle headingM(BuildContext context) => TextStyle(
    fontSize: 18.sp,
    fontWeight: FontWeight.w500,
    fontFamily: _fontFamily,
    color: context.colors.textPrimary,
  );

  static TextStyle headingS(BuildContext context) => TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
    fontFamily: _fontFamily,
    color: context.colors.textPrimary,
  );

  static TextStyle headingXS(BuildContext context) => TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    fontFamily: _fontFamily,
    color: context.colors.textPrimary,
  );

  static TextStyle headingXSBold(BuildContext context) => TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
    fontFamily: _fontFamily,
    color: context.colors.textPrimary,
  );

  // Heading variants pre-colored for use on muted backgrounds.
  static TextStyle headingXSSecondary(BuildContext context) => TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    fontFamily: _fontFamily,
    color: context.colors.textSecondary,
  );

  static TextStyle headingXSBoldSecondary(BuildContext context) => TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
    fontFamily: _fontFamily,
    color: context.colors.textSecondary,
  );

  static TextStyle headingMPrimary(BuildContext context) => TextStyle(
    fontSize: 18.sp,
    fontWeight: FontWeight.w500,
    fontFamily: _fontFamily,
    color: context.colors.primary,
  );

  // Labels
  static TextStyle labelL(BuildContext context) => TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    fontFamily: _fontFamily,
    color: context.colors.textPrimary,
  );

  static TextStyle labelM(BuildContext context) => TextStyle(
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
    fontFamily: _fontFamily,
    color: context.colors.textPrimary,
  );

  // Label variants pre-colored for secondary/tertiary emphasis.
  static TextStyle labelLSecondary(BuildContext context) => TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    fontFamily: _fontFamily,
    color: context.colors.textSecondary,
  );

  static TextStyle labelLTertiary(BuildContext context) => TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    fontFamily: _fontFamily,
    color: context.colors.textTertiary,
  );

  static TextStyle labelMSecondary(BuildContext context) => TextStyle(
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
    fontFamily: _fontFamily,
    color: context.colors.textSecondary,
  );

  static TextStyle labelMTertiary(BuildContext context) => TextStyle(
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
    fontFamily: _fontFamily,
    color: context.colors.textTertiary,
  );

  static TextStyle labelMBoldAccent(BuildContext context) => TextStyle(
    fontSize: 12.sp,
    fontWeight: FontWeight.w600,
    fontFamily: _fontFamily,
    color: context.colors.primary,
  );

  // Paragraphs
  static TextStyle paragraphBase(BuildContext context) => TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    fontFamily: _fontFamily,
    color: context.colors.textPrimary,
  );

  static TextStyle paragraphSmall(BuildContext context) => TextStyle(
    fontSize: 10.sp,
    fontWeight: FontWeight.w400,
    fontFamily: _fontFamily,
    color: context.colors.textPrimary,
  );

  // Buttons
  static TextStyle buttonText(BuildContext context) => TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    fontFamily: _fontFamily,
    color: context.colors.textPrimary,
  );

  // Inputs & labels
  static TextStyle inputLabel(BuildContext context) => TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    fontFamily: _fontFamily,
    color: context.colors.textPrimary,
  );

  // General purpose
  static TextStyle bodyText(BuildContext context) => TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    fontFamily: _fontFamily,
    color: context.colors.textPrimary,
  );
}
