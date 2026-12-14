import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/app_theme_controller.dart';

void main() => runApp(const ProviderScope(child: FarmicoApp()));

/// Reference device size (logical points) that all `.w`/`.h`/`.r`/`.sp`
/// sizing in the app is scaled relative to — iPhone 17 Pro, the device
/// used for this app's screen mockups.
const _designSize = Size(402, 874);

class FarmicoApp extends StatelessWidget {
  const FarmicoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: _designSize,
      minTextAdapt: true,
      builder: (context, child) {
        return ValueListenableBuilder<ThemeMode>(
          valueListenable: AppThemeController.instance,
          builder: (context, themeMode, _) {
            return MaterialApp.router(
              debugShowCheckedModeBanner: false,
              theme: AppTheme.light,
              darkTheme: AppTheme.dark,
              themeMode: themeMode,
              routerConfig: router,
            );
          },
        );
      },
    );
  }
}
