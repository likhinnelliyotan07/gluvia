import 'package:flutter/material.dart';

import '../extensions/gl_theme_extension.dart';
import '../styles/gl_input_styles.dart';
import '../tokens/gl_typography.dart';
import 'gl_component_themes.dart';
import 'gl_dark_theme.dart';
import 'gl_light_theme.dart';

/// Entry point for Gluvia themes.
///
/// Applications use [light]/[dark] directly or add brand-specific
/// `ThemeData.copyWith` overrides while still consuming shared tokens.
class GlTheme {
  GlTheme._();

  /// Light theme with optional extra [extensions].
  static ThemeData light({Iterable<ThemeExtension<dynamic>>? extensions}) {
    final scheme = GlLightTheme.colorScheme;
    return ThemeData(
      brightness: Brightness.light,
      colorScheme: scheme,
      scaffoldBackgroundColor: GlLightTheme.scaffoldBackground,
      textTheme: GlTypography.lightTextTheme(),
      appBarTheme: GlComponentThemes.appBarTheme(scheme),
      inputDecorationTheme: GlInputStyles.theme(scheme),
      elevatedButtonTheme: GlComponentThemes.elevatedButtonTheme(scheme),
      outlinedButtonTheme: GlComponentThemes.outlinedButtonTheme(scheme),
      textButtonTheme: GlComponentThemes.textButtonTheme(scheme),
      navigationBarTheme: GlComponentThemes.navigationBarTheme(scheme),
      navigationRailTheme: GlComponentThemes.navigationRailTheme(scheme),
      extensions: [GlPalette.light, ...?extensions],
    );
  }

  /// Dark theme with optional extra [extensions].
  static ThemeData dark({Iterable<ThemeExtension<dynamic>>? extensions}) {
    final scheme = GlDarkTheme.colorScheme;
    return ThemeData(
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: GlDarkTheme.scaffoldBackground,
      textTheme: GlTypography.darkTextTheme(),
      appBarTheme: GlComponentThemes.appBarTheme(scheme),
      inputDecorationTheme: GlInputStyles.theme(scheme),
      elevatedButtonTheme: GlComponentThemes.elevatedButtonTheme(scheme),
      outlinedButtonTheme: GlComponentThemes.outlinedButtonTheme(scheme),
      textButtonTheme: GlComponentThemes.textButtonTheme(scheme),
      navigationBarTheme: GlComponentThemes.navigationBarTheme(scheme),
      navigationRailTheme: GlComponentThemes.navigationRailTheme(scheme),
      extensions: [GlPalette.dark, ...?extensions],
    );
  }
}
