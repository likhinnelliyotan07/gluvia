/// Asset directory conventions.
///
/// Only directories are listed; individual asset filenames are added when
/// the assets are committed, to avoid broken references.
abstract final class AssetConstants {
  /// Shared images.
  static const String imagesCommonDir = 'assets/images/common/';

  /// Onboarding imagery.
  static const String imagesOnboardingDir = 'assets/images/onboarding/';

  /// Placeholder imagery.
  static const String imagesPlaceholdersDir = 'assets/images/placeholders/';

  /// Icon assets.
  static const String iconsDir = 'assets/icons/';

  /// Animation assets (Lottie/Rive).
  static const String animationsDir = 'assets/animations/';

  /// Bundled fonts.
  static const String fontsDir = 'assets/fonts/';

  /// Generic placeholder files.
  static const String placeholdersDir = 'assets/placeholders/';
}
