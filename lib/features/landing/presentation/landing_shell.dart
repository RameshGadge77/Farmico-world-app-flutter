import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/farmico_app_bar.dart';
import '../../../core/widgets/pill_nav_bar.dart';
import '../domain/landing_destination.dart';
import '../domain/landing_tabs.dart';

/// Shell that picks which tab set (market vs. dashboard) to show around the
/// active [StatefulNavigationShell] branch.
class LandingShell extends StatelessWidget {
  const LandingShell({super.key, required this.shell});
  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context) {
    final current = LandingDestination.values[shell.currentIndex];
    final tabs = current.tabSet == LandingTabSet.market
        ? marketTabs
        : dashboardTabs;

    return Scaffold(
      appBar: const FarmicoAppBar(notificationCount: 3),
      body: shell,
      bottomNavigationBar: PillNavBar(
        tabs: tabs,
        currentDestination: current,
        onTap: (tab) => shell.goBranch(
          tab.destination.index,
          initialLocation: tab.destination == current,
        ),
      ),
    );
  }
}
