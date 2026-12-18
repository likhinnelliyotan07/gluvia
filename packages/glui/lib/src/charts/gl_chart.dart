import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';

/// Chart frame for data visualizations.
///
/// Wraps the plot area with Gluvia styling. Actual rendering is delegated
/// to [child]; until a charting approach is chosen this renders a framed
/// placeholder.
class GlChart extends StatelessWidget {
  /// Creates a chart frame.
  const GlChart({
    super.key,
    required this.child,
    this.height = GlSizes.chartHeight,
  });

  /// Plot area content.
  final Widget child;

  /// Chart height.
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Container(
        decoration: GlBoxStyles.card(context),
        padding: const EdgeInsets.all(GlSpacing.md),
        child: child,
      ),
    );
  }
}
