/// Asset directory and filename conventions.
///
/// Centralizes all asset paths so widgets and loaders never hardcode paths.
abstract final class AssetConstants {
  /// Shared images.
  static const String imagesCommonDir = 'assets/images/common/';

  /// Auth (login/signup) illustration asset path.
  static const String authIllustration =
      '${imagesCommonDir}auth_illustration.png';

  /// Diet tracking salad bowl illustration asset path.
  static const String dietSaladImage = '${imagesCommonDir}diet_salad.png';

  /// Onboarding imagery.
  static const String imagesOnboardingDir = 'assets/images/onboarding/';

  /// Splash illustration asset path.
  static const String splashIllustration =
      '${imagesOnboardingDir}splash_illustration.png';

  /// Patient onboarding family illustration asset path.
  static const String onboardingFamilyIllustration =
      '${imagesOnboardingDir}onboarding_family.png';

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

  /// JSON theme directory.
  static const String themesDir = 'assets/themes/';

  /// JSON localization directory.
  static const String l10nDir = 'assets/l10n/';

  /// JSON dimensions directory.
  static const String dimensionsDir = 'assets/dimensions/';

  /// Default dimensions JSON file.
  static const String dimensionsFile = '${dimensionsDir}dimensions.json';

  /// Returns the asset path for a named theme JSON file.
  static String themeJson(String themeName) => '$themesDir$themeName.json';

  /// Returns the asset path for a locale JSON file (e.g. `en`, `hi`, `ml`).
  static String localeJson(String languageCode) => '$l10nDir$languageCode.json';
}
