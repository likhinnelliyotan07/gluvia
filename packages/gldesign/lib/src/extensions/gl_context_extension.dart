import 'package:flutter/material.dart';

import '../responsive/gl_breakpoints.dart';
import 'gl_theme_extension.dart';

/// Context shortcuts for Gluvia design tokens and themes.
extension GlContextExtension on BuildContext {
  /// The [GlPalette] for the active theme.
  GlPalette get glPalette =>
      Theme.of(this).extension<GlPalette>() ?? GlPalette.light;

  /// The active color scheme.
  ColorScheme get glScheme => Theme.of(this).colorScheme;

  /// The active responsive bucket.
  GlResponsiveSize get glResponsiveSize =>
      GlBreakpoints.sizeOf(MediaQuery.sizeOf(this).width);
}
