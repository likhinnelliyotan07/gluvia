import 'package:flutter/material.dart';
import 'package:glconstants/glconstants.dart';
import 'package:gldesign/gldesign.dart';

/// Brand-specific theme configuration for Gluvia Care (TeamWell).
///
/// Loads named theme JSONs (`teamwell_light.json`, `teamwell_dark.json`) and
/// dimension tokens (`dimensions.json`) from bundled assets.
abstract final class CoachAppTheme {
  /// Reactive theme controller backed by JSON theme files.
  static final GlThemeController controller = GlThemeController();

  /// Loads theme and dimension JSONs from assets.
  static Future<void> load() => controller.loadThemes(
        lightThemeAsset: AssetConstants.themeJson('teamwell_light'),
        darkThemeAsset: AssetConstants.themeJson('teamwell_dark'),
        dimensionsAsset: AssetConstants.dimensionsFile,
      );

  /// Light theme.
  static ThemeData get light => controller.lightTheme;

  /// Dark theme.
  static ThemeData get dark => controller.darkTheme;
}
