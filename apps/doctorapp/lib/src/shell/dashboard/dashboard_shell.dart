import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';

/// Responsive scaffold for dashboard content.
///
/// Constrains the content width on tablet/desktop; the mobile layout is a
/// single column.
class DashboardShell extends StatelessWidget {
  /// Creates the shell.
  const DashboardShell({super.key, required this.child});

  /// Dashboard content.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return GlResponsiveBuilder(
      mobile: (context) => child,
      tablet: (context) => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 840),
          child: child,
        ),
      ),
    );
  }
}
