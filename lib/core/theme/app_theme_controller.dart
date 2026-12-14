import 'package:flutter/material.dart';

/// App-wide theme mode state. A plain [ValueNotifier] is enough since this
/// is the only piece of cross-cutting UI state in the app today — reach
/// for a real state-management package if that changes.
class AppThemeController extends ValueNotifier<ThemeMode> {
  AppThemeController._() : super(ThemeMode.light);

  static final AppThemeController instance = AppThemeController._();

  bool get isDark => value == ThemeMode.dark;

  void toggle() => value = isDark ? ThemeMode.light : ThemeMode.dark;
}
