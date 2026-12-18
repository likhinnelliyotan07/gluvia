import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';

/// Inline status tone.
enum GlStatusTone { active, pending, inactive, error }

/// Small colored dot with an optional localized label.
class GlStatusIndicator extends StatelessWidget {
  /// Creates a status indicator.
  const GlStatusIndicator({super.key, required this.status, this.label});

  /// Status tone.
  final GlStatusTone status;

  /// Optional localized label.
  final String? label;

  @override
  Widget build(BuildContext context) {
    final palette = context.glPalette;
    final scheme = context.glScheme;
    final color = switch (status) {
      GlStatusTone.active => palette.success,
      GlStatusTone.pending => palette.warning,
      GlStatusTone.inactive => scheme.onSurfaceVariant,
      GlStatusTone.error => scheme.error,
    };
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: GlSizes.iconXs,
          height: GlSizes.iconXs,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        if (label != null) ...[
          const SizedBox(width: GlSpacing.xs),
          Text(
            label!,
            style: Theme.of(context).textTheme.labelSmall,
          ),
        ],
      ],
    );
  }
}
