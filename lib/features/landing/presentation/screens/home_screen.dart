import 'package:flutter/material.dart';

import '../../domain/landing_destination.dart';
import '../widgets/landing_placeholder.dart';

/// Home tab screen. Replace with real content when it is ready.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) =>
      const LandingPlaceholder(LandingDestination.home);
}
