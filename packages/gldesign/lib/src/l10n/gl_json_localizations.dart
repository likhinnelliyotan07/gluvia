import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// JSON-backed multilingual localizations supporting English (`en`),
/// Hindi (`hi`), and Malayalam (`ml`).
class GlJsonLocalizations {
  /// Creates a [GlJsonLocalizations] instance from an in-memory map.
  GlJsonLocalizations(
    this.locale,
    this._strings, [
    Map<String, String>? fallbackStrings,
  ]) : _fallbackStrings = fallbackStrings ?? const <String, String>{};

  /// Active locale.
  final Locale locale;

  final Map<String, String> _strings;
  final Map<String, String> _fallbackStrings;

  /// Supported locales across all Gluvia apps.
  static const List<Locale> supportedLocales = [
    Locale('en'),
    Locale('hi'),
    Locale('ml'),
  ];

  /// Convenience accessor from [BuildContext].
  static GlJsonLocalizations of(BuildContext context) {
    final instance =
        Localizations.of<GlJsonLocalizations>(context, GlJsonLocalizations);
    assert(instance != null, 'No GlJsonLocalizations found in context.');
    return instance!;
  }

  /// Optional accessor returning `null` if not yet mounted.
  static GlJsonLocalizations? maybeOf(BuildContext context) =>
      Localizations.of<GlJsonLocalizations>(context, GlJsonLocalizations);

  /// Returns a [LocalizationsDelegate] that loads `<directory>/<lang>.json`.
  static LocalizationsDelegate<GlJsonLocalizations> delegate({
    String directory = 'assets/l10n/',
    AssetBundle? bundle,
  }) =>
      _GlJsonLocalizationsDelegate(directory: directory, bundle: bundle);

  /// Loads localization strings for [locale] from [directory].
  static Future<GlJsonLocalizations> load(
    Locale locale, {
    String directory = 'assets/l10n/',
    AssetBundle? bundle,
  }) async {
    final effectiveBundle = bundle ?? rootBundle;
    final normalizedDir = directory.endsWith('/') ? directory : '$directory/';
    final fallbackMap = await _loadJsonMap(
      '${normalizedDir}en.json',
      effectiveBundle,
    );
    final targetMap = locale.languageCode == 'en'
        ? fallbackMap
        : await _loadJsonMap(
            '$normalizedDir${locale.languageCode}.json',
            effectiveBundle,
          );
    return GlJsonLocalizations(locale, targetMap, fallbackMap);
  }

  static Future<Map<String, String>> _loadJsonMap(
    String path,
    AssetBundle bundle,
  ) async {
    try {
      final raw = await bundle.loadString(path);
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) return const <String, String>{};
      return decoded.map(
        (key, value) => MapEntry(key, value?.toString() ?? ''),
      );
    } catch (_) {
      return const <String, String>{};
    }
  }

  /// Translates [key] with optional `{placeholder}` interpolation.
  String translate(String key, {Map<String, String>? params}) {
    var result = _strings[key] ?? _fallbackStrings[key] ?? key;
    if (params != null && params.isNotEmpty) {
      params.forEach((paramKey, paramValue) {
        result = result.replaceAll('{$paramKey}', paramValue);
      });
    }
    return result;
  }

  /// Splash screen app title.
  String get splashAppName => translate('splashAppName');

  /// Splash screen tagline.
  String get splashTagline => translate('splashTagline');

  /// Splash screen multi-line description.
  String get splashDescription => translate('splashDescription');

  /// Splash screen primary CTA label.
  String get splashGetStarted => translate('splashGetStarted');

  /// Language name labels.
  String get languageEnglish => translate('languageEnglish');
  String get languageHindi => translate('languageHindi');
  String get languageMalayalam => translate('languageMalayalam');
  String get languageFullEnglish => translate('languageFullEnglish');
  String get languageFullHindi => translate('languageFullHindi');
  String get languageFullMalayalam => translate('languageFullMalayalam');

  /// Auth (login / signup) strings.
  String get authBrandPrefix => translate('authBrandPrefix');
  String get authBrandSuffix => translate('authBrandSuffix');
  String get authTagline => translate('authTagline');
  String get authWelcomeTitle => translate('authWelcomeTitle');
  String get authWelcomeSubtitle => translate('authWelcomeSubtitle');
  String get authEmailHint => translate('authEmailHint');
  String get authPasswordHint => translate('authPasswordHint');
  String get authFullNameHint => translate('authFullNameHint');
  String get authRememberMe => translate('authRememberMe');
  String get authForgotPassword => translate('authForgotPassword');
  String get authSignInButton => translate('authSignInButton');
  String get authOrDivider => translate('authOrDivider');
  String get authContinueGoogle => translate('authContinueGoogle');
  String get authContinueApple => translate('authContinueApple');
  String get authNoAccountPrompt => translate('authNoAccountPrompt');
  String get authNoAccountAction => translate('authNoAccountAction');
  String get authCreateTitle => translate('authCreateTitle');
  String get authCreateSubtitle => translate('authCreateSubtitle');
  String get authCreateButton => translate('authCreateButton');
  String get authHaveAccountPrompt => translate('authHaveAccountPrompt');
  String get authSignInLink => translate('authSignInLink');
  String get authRoleLabel => translate('authRoleLabel');
  String get authRoleHealthCoach => translate('authRoleHealthCoach');
  String get authRoleFitnessCoach => translate('authRoleFitnessCoach');
  String get authRoleDietCoach => translate('authRoleDietCoach');
  String get authRoleAdmin => translate('authRoleAdmin');
  String get authResetSent => translate('authResetSent');
  String get authConfirmPending => translate('authConfirmPending');
}

class _GlJsonLocalizationsDelegate
    extends LocalizationsDelegate<GlJsonLocalizations> {
  const _GlJsonLocalizationsDelegate({
    required this.directory,
    this.bundle,
  });

  final String directory;
  final AssetBundle? bundle;

  @override
  bool isSupported(Locale locale) => GlJsonLocalizations.supportedLocales
      .any((supported) => supported.languageCode == locale.languageCode);

  @override
  Future<GlJsonLocalizations> load(Locale locale) => GlJsonLocalizations.load(
        locale,
        directory: directory,
        bundle: bundle,
      );

  @override
  bool shouldReload(_GlJsonLocalizationsDelegate old) =>
      old.directory != directory;
}

/// Manages the active [Locale] (`en`, `hi`, `ml`) for JSON localizations.
class GlLocaleController extends ChangeNotifier {
  /// Creates a locale controller defaulting to [initialLocale].
  GlLocaleController({Locale initialLocale = const Locale('en')})
      : _locale = initialLocale;

  Locale _locale;

  /// Active locale.
  Locale get locale => _locale;

  /// Switches the active locale if supported.
  void setLocale(Locale locale) {
    if (_locale.languageCode == locale.languageCode) return;
    final isSupported = GlJsonLocalizations.supportedLocales
        .any((item) => item.languageCode == locale.languageCode);
    if (!isSupported) return;
    _locale = Locale(locale.languageCode);
    notifyListeners();
  }
}
