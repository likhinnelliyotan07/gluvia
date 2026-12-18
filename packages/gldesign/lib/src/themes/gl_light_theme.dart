import 'package:flutter/material.dart';

import '../tokens/gl_colors.dart';

/// Light color scheme and scaffold colors.
abstract final class GlLightTheme {
  /// Light [ColorScheme] built from [GlColors].
  static ColorScheme get colorScheme => const ColorScheme(
        brightness: Brightness.light,
        primary: GlColors.brand,
        onPrimary: GlColors.onBrand,
        primaryContainer: GlColors.brandContainer,
        onPrimaryContainer: GlColors.onBrandContainer,
        secondary: GlColors.accent,
        onSecondary: GlColors.onAccent,
        error: GlColors.danger,
        onError: GlColors.onBrand,
        surface: GlColors.surface,
        onSurface: GlColors.ink,
        surfaceContainerHighest: GlColors.surfaceAlt,
        onSurfaceVariant: GlColors.inkSoft,
        outlineVariant: GlColors.outline,
      );

  /// Scaffold background for light themes.
  static Color get scaffoldBackground => GlColors.surfaceAlt;
}
