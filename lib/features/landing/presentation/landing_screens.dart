import 'package:flutter/material.dart';

import '../domain/landing_destination.dart';
import 'screens/cold_chain_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/farmico_x_screen.dart';
import 'screens/farms_screen.dart';
import 'screens/home_screen.dart';
import 'screens/orders_screen.dart';
import 'screens/transactions_screen.dart';
import 'screens/watchlist_screen.dart';

/// Resolves each [LandingDestination] to the screen widget it shows.
///
/// A `switch` over the enum keeps this exhaustive: adding a destination
/// without adding its case here is a compile error, not a runtime one.
Widget buildLandingScreen(LandingDestination destination) {
  return switch (destination) {
    LandingDestination.farmicoX => const FarmicoXScreen(),
    LandingDestination.home => const HomeScreen(),
    LandingDestination.coldChain => const ColdChainScreen(),
    LandingDestination.farms => const FarmsScreen(),
    LandingDestination.watchlist => const WatchlistScreen(),
    LandingDestination.orders => const OrdersScreen(),
    LandingDestination.transactions => const TransactionsScreen(),
    LandingDestination.dashboard => const DashboardScreen(),
  };
}
