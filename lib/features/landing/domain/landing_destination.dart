import 'package:flutter/material.dart';

/// The two groups of bottom-tab destinations.
enum LandingTabSet { market, dashboard }

/// Every screen reachable from the landing shell's bottom navigation.
///
/// This enum is the single source of truth for a destination's route path,
/// display label, icon, and which tab set it belongs to — no stringly-typed
/// paths or title lookups elsewhere. Declaration order is also branch
/// order in [GoRouter] (see `app_router.dart`), and `.index` doubles as the
/// shell branch index, so adding a destination here is enough to wire up
/// its route; the compiler enforces a matching screen via the exhaustive
/// `switch` in `landing_screens.dart`.
enum LandingDestination {
  farmicoX(
    path: '/farmicox',
    label: 'FarmicoX',
    icon: Icons.swap_horiz,
    tabSet: LandingTabSet.market,
  ),
  home(
    path: '/home',
    label: 'Home',
    icon: Icons.home_outlined,
    tabSet: LandingTabSet.market,
  ),
  coldChain(
    path: '/cold-chain',
    label: 'Cold Chain',
    icon: Icons.ac_unit,
    tabSet: LandingTabSet.market,
  ),
  farms(
    path: '/farms',
    label: 'Farms',
    icon: Icons.agriculture_outlined,
    tabSet: LandingTabSet.market,
  ),
  watchlist(
    path: '/watchlist',
    label: 'Watchlist',
    icon: Icons.star_border,
    tabSet: LandingTabSet.dashboard,
  ),
  orders(
    path: '/orders',
    label: 'Orders',
    icon: Icons.local_shipping_outlined,
    tabSet: LandingTabSet.dashboard,
  ),
  transactions(
    path: '/transactions',
    label: 'Transactions',
    icon: Icons.description_outlined,
    tabSet: LandingTabSet.dashboard,
  ),
  dashboard(
    path: '/dashboard',
    label: 'Dashboard',
    icon: Icons.dashboard_outlined,
    tabSet: LandingTabSet.dashboard,
  );

  const LandingDestination({
    required this.path,
    required this.label,
    required this.icon,
    required this.tabSet,
  });

  final String path;
  final String label;
  final IconData icon;
  final LandingTabSet tabSet;
}
