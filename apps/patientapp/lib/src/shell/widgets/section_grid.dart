import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';

/// Grid that adapts its column count to the active breakpoint.
class SectionGrid extends StatelessWidget {
  /// Creates the grid.
  const SectionGrid({
    super.key,
    required this.children,
    this.spacing = GlSpacing.md,
  });

  /// Grid children.
  final List<Widget> children;

  /// Horizontal and vertical spacing.
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return GlResponsiveBuilder(
      mobile: (context) => Column(
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0) SizedBox(height: spacing),
            children[i],
          ],
        ],
      ),
      tablet: (context) => GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: spacing,
        crossAxisSpacing: spacing,
        childAspectRatio: 2.8,
        children: children,
      ),
      desktop: (context) => GridView.count(
        crossAxisCount: 3,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: spacing,
        crossAxisSpacing: spacing,
        childAspectRatio: 2.8,
        children: children,
      ),
    );
  }
}
