import 'package:flutter/material.dart';

import 'gl_nav_destination.dart';

/// Navigation rail for tablet and desktop layouts.
class GlNavigationRail extends StatelessWidget {
  /// Creates a navigation rail.
  const GlNavigationRail({
    super.key,
    required this.destinations,
    required this.selectedIndex,
    this.onDestinationSelected,
  });

  /// Destinations (labels are localized by the caller).
  final List<GlNavDestination> destinations;

  /// Selected index.
  final int selectedIndex;

  /// Selection callback.
  final ValueChanged<int>? onDestinationSelected;

  @override
  Widget build(BuildContext context) {
    return NavigationRail(
      labelType: NavigationRailLabelType.all,
      selectedIndex: selectedIndex,
      onDestinationSelected: onDestinationSelected,
      destinations: [
        for (final destination in destinations)
          NavigationRailDestination(
            icon: Icon(destination.icon),
            selectedIcon: Icon(destination.selectedIcon),
            label: Text(destination.label),
          ),
      ],
    );
  }
}
