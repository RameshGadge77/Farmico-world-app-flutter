import 'package:go_router/go_router.dart';

import '../../features/account/presentation/account_screen.dart';
import '../../features/landing/domain/landing_destination.dart';
import '../../features/landing/presentation/landing_screens.dart';
import '../../features/landing/presentation/landing_shell.dart';
import 'app_route_names.dart';

final router = GoRouter(
  initialLocation: AppRoutes.login,
  routes: [
    GoRoute(
      path: AppRoutes.account,
      builder: (context, state) => const AccountScreen(),
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) => LandingShell(shell: shell),
      branches: [
        for (final destination in LandingDestination.values)
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: destination.path,
                builder: (context, state) => buildLandingScreen(destination),
              ),
            ],
          ),
      ],
    ),
  ],
);
