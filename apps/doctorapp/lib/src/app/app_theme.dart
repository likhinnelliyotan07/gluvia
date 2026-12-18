import 'package:flutter/material.dart';
import 'package:glconstants/glconstants.dart';
import 'package:gldesign/gldesign.dart';

/// Brand-specific theme configuration for Gluvia Clinical (CarePro).
///
/// Loads named theme JSONs (`carepro_light.json`, `carepro_dark.json`) and
/// dimension tokens (`dimensions.json`) from bundled assets.
abstract final class DoctorAppTheme {
  /// Reactive theme controller backed by JSON theme files.
  static final GlThemeController controller = GlThemeController();

  /// Loads theme and dimension JSONs from assets.
  static Future<void> load() => controller.loadThemes(
        lightThemeAsset: AssetConstants.themeJson('carepro_light'),
        darkThemeAsset: AssetConstants.themeJson('carepro_dark'),
        dimensionsAsset: AssetConstants.dimensionsFile,
      );

  /// Light theme.
  static ThemeData get light => controller.lightTheme;

  /// Dark theme.
  static ThemeData get dark => controller.darkTheme;
}
