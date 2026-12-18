import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';

/// Loading indicator, centered within available space by default.
class GlLoader extends StatelessWidget {
  /// Creates a loader.
  const GlLoader({super.key, this.centered = true});

  /// Whether to center the indicator.
  final bool centered;

  @override
  Widget build(BuildContext context) {
    const indicator = SizedBox(
      width: GlSizes.iconLg,
      height: GlSizes.iconLg,
      child: CircularProgressIndicator(strokeWidth: 2.5),
    );
    return centered ? const Center(child: indicator) : indicator;
  }
}
