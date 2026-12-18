import 'package:flutter/material.dart';

import '../tokens/gl_colors.dart';

/// Dark color scheme and scaffold colors.
abstract final class GlDarkTheme {
  /// Dark [ColorScheme] built from [GlColors].
  static ColorScheme get colorScheme => const ColorScheme(
        brightness: Brightness.dark,
        primary: GlColors.brandContainer,
        onPrimary: GlColors.onBrandContainer,
        primaryContainer: GlColors.brand,
        onPrimaryContainer: GlColors.onBrand,
        secondary: GlColors.accent,
        onSecondary: GlColors.onAccent,
        error: GlColors.danger,
        onError: GlColors.ink,
        surface: GlColors.surfaceDark,
        onSurface: GlColors.inkDark,
        surfaceContainerHighest: GlColors.surfaceAltDark,
        onSurfaceVariant: GlColors.inkSoftDark,
        outlineVariant: GlColors.outlineDark,
      );

  /// Scaffold background for dark themes.
  static Color get scaffoldBackground => GlColors.surfaceDark;
}
