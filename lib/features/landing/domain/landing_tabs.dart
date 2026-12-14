import 'package:flutter/material.dart';

import 'landing_destination.dart';
import 'landing_tab.dart';

/// Bottom tabs shown while browsing the market screen set.
const marketTabs = [
  // "Markets" has no screen of its own: it opens the dashboard set.
  LandingTab(
    label: 'Markets',
    icon: Icons.storefront_outlined,
    destination: LandingDestination.dashboard,
  ),
  LandingTab.forDestination(LandingDestination.farmicoX),
  LandingTab.forDestination(LandingDestination.home),
  LandingTab.forDestination(LandingDestination.coldChain),
  LandingTab.forDestination(LandingDestination.farms),
];

/// Bottom tabs shown while browsing the dashboard screen set.
const dashboardTabs = [
  // "Marketplace" goes back to the market set.
  LandingTab(
    label: 'Marketplace',
    icon: Icons.storefront_outlined,
    destination: LandingDestination.home,
  ),
  LandingTab.forDestination(LandingDestination.watchlist),
  LandingTab.forDestination(LandingDestination.orders),
  LandingTab.forDestination(LandingDestination.transactions),
  LandingTab.forDestination(LandingDestination.dashboard),
];
