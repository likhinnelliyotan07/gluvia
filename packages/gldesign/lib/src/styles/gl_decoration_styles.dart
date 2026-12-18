import 'package:flutter/material.dart';

import '../tokens/gl_colors.dart';
import '../tokens/gl_opacity.dart';

/// Decorations not covered by boxes/inputs (gradients, scrims, badges).
abstract final class GlDecorationStyles {
  /// Brand gradient used by hero sections.
  static const LinearGradient brandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [GlColors.brand, GlColors.accent],
  );

  /// Scrim decoration for modal overlays.
  static BoxDecoration scrim(BuildContext context) => BoxDecoration(
        color: Theme.of(context)
            .colorScheme
            .scrim
            .withValues(alpha: GlOpacity.scrim),
      );

  /// Circular tinted badge container.
  static BoxDecoration circularBadge(
    BuildContext context, {
    Color? color,
  }) =>
      BoxDecoration(
        color: (color ?? Theme.of(context).colorScheme.primary)
            .withValues(alpha: GlOpacity.surfaceTint),
        shape: BoxShape.circle,
      );
}
