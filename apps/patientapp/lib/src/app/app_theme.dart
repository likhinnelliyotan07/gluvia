import 'package:flutter/material.dart';
import 'package:glconstants/glconstants.dart';
import 'package:gldesign/gldesign.dart';

/// Brand-specific theme configuration for Gluvia Connect (MyHealth).
///
/// Loads named theme JSONs (`myhealth_light.json`, `myhealth_dark.json`) and
/// dimension tokens (`dimensions.json`) from bundled assets.
abstract final class PatientAppTheme {
  /// Reactive theme controller backed by JSON theme files.
  static final GlThemeController controller = GlThemeController();

  /// Loads theme and dimension JSONs from assets.
  static Future<void> load() => controller.loadThemes(
        lightThemeAsset: AssetConstants.themeJson('myhealth_light'),
        darkThemeAsset: AssetConstants.themeJson('myhealth_dark'),
        dimensionsAsset: AssetConstants.dimensionsFile,
      );

  /// Light theme.
  static ThemeData get light => controller.lightTheme;

  /// Dark theme.
  static ThemeData get dark => controller.darkTheme;
}
