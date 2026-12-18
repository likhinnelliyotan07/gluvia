import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';

/// Brand-specific theme configuration for Gluvia Connect.
///
/// Consumes the shared [GlTheme] tokens; product-level overrides are added
/// here without introducing hardcoded styling values.
abstract final class PatientAppTheme {
  /// Light theme.
  static ThemeData get light => GlTheme.light().copyWith(
      // TODO(theme): product-level light overrides.
      );

  /// Dark theme.
  static ThemeData get dark => GlTheme.dark().copyWith(
      // TODO(theme): product-level dark overrides.
      );
}
