import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';

import 'gl_nav_destination.dart';

/// Bottom navigation bar for mobile layouts.
class GlNavigationBar extends StatelessWidget {
  /// Creates a navigation bar.
  const GlNavigationBar({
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
    return NavigationBar(
      height: GlSizes.navBarHeight,
      selectedIndex: selectedIndex,
      onDestinationSelected: onDestinationSelected,
      destinations: [
        for (final destination in destinations)
          NavigationDestination(
            icon: Icon(destination.icon),
            selectedIcon: Icon(destination.selectedIcon),
            label: destination.label,
          ),
      ],
    );
  }
}
