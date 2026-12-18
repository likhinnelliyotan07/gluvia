import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';

/// Badge tone.
enum GlBadgeTone { neutral, success, warning, danger, info }

/// Small status badge. [label] is provided by the caller.
class GlBadge extends StatelessWidget {
  /// Creates a badge.
  const GlBadge({
    super.key,
    required this.label,
    this.tone = GlBadgeTone.neutral,
  });

  /// Badge label (localized by the caller).
  final String label;

  /// Badge tone.
  final GlBadgeTone tone;

  @override
  Widget build(BuildContext context) {
    final palette = context.glPalette;
    final scheme = context.glScheme;
    final (foregroundColor, backgroundColor) = switch (tone) {
      GlBadgeTone.neutral => (scheme.onSurfaceVariant, scheme.surface),
      GlBadgeTone.success => (
          palette.success,
          palette.success.withValues(alpha: GlOpacity.surfaceTint)
        ),
      GlBadgeTone.warning => (
          palette.warning,
          palette.warning.withValues(alpha: GlOpacity.surfaceTint)
        ),
      GlBadgeTone.danger => (
          scheme.error,
          scheme.error.withValues(alpha: GlOpacity.surfaceTint)
        ),
      GlBadgeTone.info => (
          palette.info,
          palette.info.withValues(alpha: GlOpacity.surfaceTint)
        ),
    };
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: GlSpacing.sm,
        vertical: GlSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(GlRadius.full),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Text(
        label,
        style: Theme.of(context)
            .textTheme
            .labelSmall
            ?.copyWith(color: foregroundColor),
      ),
    );
  }
}
