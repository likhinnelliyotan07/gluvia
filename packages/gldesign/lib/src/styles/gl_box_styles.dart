import 'package:flutter/material.dart';

import '../tokens/gl_colors.dart';
import '../tokens/gl_opacity.dart';
import '../tokens/gl_radius.dart';
import '../tokens/gl_shadows.dart';

/// Composed box decorations built from design tokens.
abstract final class GlBoxStyles {
  /// Card container for the active theme.
  static BoxDecoration card(BuildContext context) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
    return BoxDecoration(
      color: theme.colorScheme.surface,
      borderRadius: BorderRadius.circular(GlRadius.lg),
      border: Border.all(color: theme.colorScheme.outlineVariant),
      boxShadow: dark ? GlShadows.cardDark : GlShadows.card,
    );
  }

  /// Compact list tile container for the active theme.
  static BoxDecoration tile(BuildContext context) {
    final theme = Theme.of(context);
    return BoxDecoration(
      color: theme.colorScheme.surface,
      borderRadius: BorderRadius.circular(GlRadius.md),
      border: Border.all(color: theme.colorScheme.outlineVariant),
    );
  }

  /// Bottom sheet container for the active theme.
  static BoxDecoration sheet(BuildContext context) {
    final theme = Theme.of(context);
    return BoxDecoration(
      color: theme.colorScheme.surface,
      borderRadius: BorderRadius.vertical(top: Radius.circular(GlRadius.xl)),
    );
  }

  /// Tinted pill decoration.
  static BoxDecoration pill(BuildContext context, {Color? color}) {
    final tint = color ?? Theme.of(context).colorScheme.primary;
    return BoxDecoration(
      color: tint.withValues(alpha: GlOpacity.surfaceTint),
      borderRadius: BorderRadius.circular(GlRadius.full),
    );
  }

  /// Faded divider surface used by section separators.
  static BoxDecoration dividerTile(BuildContext context) => BoxDecoration(
        color: GlColors.surfaceAlt,
        borderRadius: BorderRadius.circular(GlRadius.sm),
      );
}
