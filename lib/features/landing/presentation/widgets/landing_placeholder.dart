import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../domain/landing_destination.dart';

/// Shared layout for a landing screen that hasn't been built out yet.
/// Each screen in `screens/` wraps this with its own type so it stays an
/// independent, swappable widget once real content is ready — nothing
/// else references [LandingPlaceholder] directly.
class LandingPlaceholder extends StatelessWidget {
  const LandingPlaceholder(this.destination, {super.key});
  final LandingDestination destination;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            destination.label,
            style: AppTextStyles.headingL(context),
          ),
        ),
        Expanded(
          child: Center(
            child: Text(
              '${destination.label} screen goes here',
              style: AppTextStyles.paragraphBase(context),
            ),
          ),
        ),
      ],
    );
  }
}
