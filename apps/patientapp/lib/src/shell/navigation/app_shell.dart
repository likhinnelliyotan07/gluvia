import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';
import 'package:go_router/go_router.dart';

import 'navigation_destinations.dart';

/// Responsive application shell: bottom navigation on mobile, navigation
/// rail on tablet and desktop.
class AppShell extends StatelessWidget {
  /// Creates the shell.
  const AppShell({super.key, required this.navigationShell});

  /// The stateful shell driving the navigation branches.
  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return GlResponsiveBuilder(
      mobile: (context) => Scaffold(
        body: navigationShell,
        bottomNavigationBar: GlNavigationBar(
          destinations: buildNavigationDestinations(context),
          selectedIndex: navigationShell.currentIndex,
          onDestinationSelected: navigationShell.goBranch,
        ),
      ),
      tablet: (context) => Scaffold(
        body: Row(
          children: [
            GlNavigationRail(
              destinations: buildNavigationDestinations(context),
              selectedIndex: navigationShell.currentIndex,
              onDestinationSelected: navigationShell.goBranch,
            ),
            const VerticalDivider(width: 1),
            Expanded(child: navigationShell),
          ],
        ),
      ),
    );
  }
}
