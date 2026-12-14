// The public `label`/`icon` constructor params are intentionally stored
// under private field names so [label]/[icon] can stay getters with a
// destination-based fallback.
// ignore_for_file: prefer_initializing_formals
import 'package:flutter/material.dart';

import 'landing_destination.dart';

/// A bottom-tab entry. Usually built with [LandingTab.forDestination] so
/// its label/icon mirror the destination's own identity; pass [label] /
/// [icon] only for cross-set shortcuts ("Markets" / "Marketplace") whose
/// display differs from the destination they open.
class LandingTab {
  const LandingTab({required this.destination, String? label, IconData? icon})
    : _label = label,
      _icon = icon;

  const LandingTab.forDestination(this.destination)
    : _label = null,
      _icon = null;

  final LandingDestination destination;
  final String? _label;
  final IconData? _icon;

  String get label => _label ?? destination.label;
  IconData get icon => _icon ?? destination.icon;
}
