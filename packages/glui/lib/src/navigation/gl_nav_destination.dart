import 'package:flutter/material.dart';

/// Data describing one navigation destination (label + icons).
class GlNavDestination {
  /// Creates a destination.
  const GlNavDestination({
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });

  /// Localized destination label.
  final String label;

  /// Unselected icon.
  final IconData icon;

  /// Selected icon.
  final IconData selectedIcon;
}
