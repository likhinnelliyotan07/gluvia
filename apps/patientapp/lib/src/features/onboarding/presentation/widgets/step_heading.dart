import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';

/// Heading shown at the top of each onboarding step.
class StepHeading extends StatelessWidget {
  /// Creates the heading.
  const StepHeading({super.key, required this.title, required this.subtitle});

  /// Step title.
  final String title;

  /// Step subtitle.
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: GlSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: textTheme.titleLarge),
          const SizedBox(height: GlSpacing.xs),
          Text(
            subtitle,
            style: textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
