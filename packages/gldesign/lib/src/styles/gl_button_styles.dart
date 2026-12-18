import 'package:flutter/material.dart';

import '../tokens/gl_opacity.dart';
import '../tokens/gl_radius.dart';
import '../tokens/gl_sizes.dart';

/// Button styles composed from design tokens.
abstract final class GlButtonStyles {
  /// Primary filled button.
  static ButtonStyle primary(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ElevatedButton.styleFrom(
      backgroundColor: scheme.primary,
      foregroundColor: scheme.onPrimary,
      disabledBackgroundColor:
          scheme.primary.withValues(alpha: GlOpacity.disabled),
      disabledForegroundColor: scheme.onPrimary,
      minimumSize: const Size(GlSizes.touchTarget, GlSizes.buttonHeight),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(GlRadius.md),
      ),
    );
  }

  /// Secondary filled button.
  static ButtonStyle secondary(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ElevatedButton.styleFrom(
      backgroundColor: scheme.secondary,
      foregroundColor: scheme.onSecondary,
      minimumSize: const Size(GlSizes.touchTarget, GlSizes.buttonHeight),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(GlRadius.md),
      ),
    );
  }

  /// Outlined button.
  static ButtonStyle outlined(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return OutlinedButton.styleFrom(
      foregroundColor: scheme.primary,
      minimumSize: const Size(GlSizes.touchTarget, GlSizes.buttonHeight),
      side: BorderSide(color: scheme.primary),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(GlRadius.md),
      ),
    );
  }

  /// Destructive button.
  static ButtonStyle danger(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ElevatedButton.styleFrom(
      backgroundColor: scheme.error,
      foregroundColor: scheme.onError,
      minimumSize: const Size(GlSizes.touchTarget, GlSizes.buttonHeight),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(GlRadius.md),
      ),
    );
  }
}
