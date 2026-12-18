import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';

/// Section with optional heading, used to group screen content.
class GlSection extends StatelessWidget {
  /// Creates a section.
  const GlSection({super.key, required this.child, this.heading});

  /// Section content.
  final Widget child;

  /// Optional heading widget.
  final Widget? heading;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (heading != null) ...[
          heading!,
          const SizedBox(height: GlSpacing.md),
        ],
        child,
      ],
    );
  }
}
