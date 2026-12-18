import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../extensions/gl_theme_extension.dart';
import '../styles/gl_input_styles.dart';
import '../tokens/gl_colors.dart';
import '../tokens/gl_dimensions.dart';
import '../tokens/gl_typography.dart';
import 'gl_component_themes.dart';
import 'gl_dark_theme.dart';
import 'gl_light_theme.dart';
import 'gl_splash_theme.dart';

/// Loads and parses named theme JSON files from `assets/themes/<name>.json`.
///
/// Each theme JSON controls `brightness`, `colors` (used to construct the
/// [ColorScheme] and [GlPalette]), and `splash` ([GlSplashThemeExtension]).
class GlJsonThemeLoader {
  GlJsonThemeLoader._();

  /// Loads a named theme JSON from [assetPath] and builds a [ThemeData].
  ///
  /// Falls back to [GlLightTheme] / [GlDarkTheme] defaults if loading fails.
  static Future<ThemeData> loadFromAsset(
    String assetPath, {
    GlDimensions dimensions = GlDimensions.defaults,
    AssetBundle? bundle,
  }) async {
    try {
      final raw = await (bundle ?? rootBundle).loadString(assetPath);
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return fromJson(decoded, dimensions: dimensions);
    } catch (_) {
      return fallbackTheme(
        brightness: Brightness.light,
        dimensions: dimensions,
      );
    }
  }

  /// Parses a [ThemeData] from a decoded theme JSON map.
  static ThemeData fromJson(
    Map<String, dynamic> json, {
    GlDimensions dimensions = GlDimensions.defaults,
  }) {
    final brightnessStr =
        (json['brightness'] as String?)?.toLowerCase() ?? 'light';
    final brightness =
        brightnessStr == 'dark' ? Brightness.dark : Brightness.light;
    final isDark = brightness == Brightness.dark;

    final colors = json['colors'] is Map<String, dynamic>
        ? json['colors'] as Map<String, dynamic>
        : const <String, dynamic>{};

    final baseScheme =
        isDark ? GlDarkTheme.colorScheme : GlLightTheme.colorScheme;
    final scheme = baseScheme.copyWith(
      brightness: brightness,
      primary: _parseColor(colors['primary']) ?? baseScheme.primary,
      onPrimary: _parseColor(colors['onPrimary']) ?? baseScheme.onPrimary,
      primaryContainer:
          _parseColor(colors['primaryContainer']) ?? baseScheme.primaryContainer,
      onPrimaryContainer: _parseColor(colors['onPrimaryContainer']) ??
          baseScheme.onPrimaryContainer,
      secondary: _parseColor(colors['secondary']) ?? baseScheme.secondary,
      onSecondary: _parseColor(colors['onSecondary']) ?? baseScheme.onSecondary,
      error: _parseColor(colors['danger']) ?? baseScheme.error,
      surface: _parseColor(colors['surface']) ?? baseScheme.surface,
      onSurface: _parseColor(colors['textPrimary']) ?? baseScheme.onSurface,
      surfaceContainerHighest: _parseColor(colors['surfaceAlt']) ??
          baseScheme.surfaceContainerHighest,
      onSurfaceVariant:
          _parseColor(colors['textSecondary']) ?? baseScheme.onSurfaceVariant,
      outlineVariant:
          _parseColor(colors['outline']) ?? baseScheme.outlineVariant,
    );

    final scaffoldBg = _parseColor(colors['background']) ??
        (isDark
            ? GlDarkTheme.scaffoldBackground
            : GlLightTheme.scaffoldBackground);

    final palette = GlPalette(
      glucoseLow: _parseColor(colors['glucoseLow']) ?? GlColors.glucoseLow,
      glucoseInRange:
          _parseColor(colors['glucoseInRange']) ?? GlColors.glucoseInRange,
      glucoseHigh: _parseColor(colors['glucoseHigh']) ?? GlColors.glucoseHigh,
      success: _parseColor(colors['success']) ?? GlColors.success,
      warning: _parseColor(colors['warning']) ?? GlColors.warning,
      info: _parseColor(colors['info']) ?? GlColors.info,
    );

    final splashJson = json['splash'] is Map<String, dynamic>
        ? json['splash'] as Map<String, dynamic>
        : const <String, dynamic>{};
    final splashTheme = GlSplashThemeExtension.fromJson(splashJson);

    return ThemeData(
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: scaffoldBg,
      textTheme: isDark
          ? GlTypography.darkTextTheme()
          : GlTypography.lightTextTheme(),
      appBarTheme: GlComponentThemes.appBarTheme(scheme),
      inputDecorationTheme: GlInputStyles.theme(scheme),
      elevatedButtonTheme: GlComponentThemes.elevatedButtonTheme(scheme),
      outlinedButtonTheme: GlComponentThemes.outlinedButtonTheme(scheme),
      textButtonTheme: GlComponentThemes.textButtonTheme(scheme),
      navigationBarTheme: GlComponentThemes.navigationBarTheme(scheme),
      navigationRailTheme: GlComponentThemes.navigationRailTheme(scheme),
      extensions: [
        palette,
        dimensions,
        splashTheme,
      ],
    );
  }

  /// Builds a default [ThemeData] without async I/O (useful in tests).
  static ThemeData fallbackTheme({
    required Brightness brightness,
    GlDimensions dimensions = GlDimensions.defaults,
    GlSplashThemeExtension splashTheme = GlSplashThemeExtension.defaults,
  }) {
    final isDark = brightness == Brightness.dark;
    final scheme =
        isDark ? GlDarkTheme.colorScheme : GlLightTheme.colorScheme;
    return ThemeData(
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: isDark
          ? GlDarkTheme.scaffoldBackground
          : GlLightTheme.scaffoldBackground,
      textTheme: isDark
          ? GlTypography.darkTextTheme()
          : GlTypography.lightTextTheme(),
      appBarTheme: GlComponentThemes.appBarTheme(scheme),
      inputDecorationTheme: GlInputStyles.theme(scheme),
      elevatedButtonTheme: GlComponentThemes.elevatedButtonTheme(scheme),
      outlinedButtonTheme: GlComponentThemes.outlinedButtonTheme(scheme),
      textButtonTheme: GlComponentThemes.textButtonTheme(scheme),
      navigationBarTheme: GlComponentThemes.navigationBarTheme(scheme),
      navigationRailTheme: GlComponentThemes.navigationRailTheme(scheme),
      extensions: [
        isDark ? GlPalette.dark : GlPalette.light,
        dimensions,
        splashTheme,
      ],
    );
  }

  static Color? _parseColor(Object? raw) {
    if (raw is! String) return null;
    final cleaned = raw.trim().replaceFirst('#', '');
    if (cleaned.length == 6) {
      final value = int.tryParse('FF$cleaned', radix: 16);
      return value == null ? null : Color(value);
    }
    if (cleaned.length == 8) {
      final value = int.tryParse(cleaned, radix: 16);
      return value == null ? null : Color(value);
    }
    return null;
  }
}

/// Manages active light/dark [ThemeData] loaded from named JSON theme files.
class GlThemeController extends ChangeNotifier {
  /// Creates a theme controller with optional initial light/dark themes.
  GlThemeController({
    ThemeData? lightTheme,
    ThemeData? darkTheme,
    ThemeMode themeMode = ThemeMode.light,
  })  : _lightTheme = lightTheme ??
            GlJsonThemeLoader.fallbackTheme(brightness: Brightness.light),
        _darkTheme = darkTheme ??
            GlJsonThemeLoader.fallbackTheme(brightness: Brightness.dark),
        _themeMode = themeMode;

  ThemeData _lightTheme;
  ThemeData _darkTheme;
  ThemeMode _themeMode;

  /// Active light theme.
  ThemeData get lightTheme => _lightTheme;

  /// Active dark theme.
  ThemeData get darkTheme => _darkTheme;

  /// Active theme mode.
  ThemeMode get themeMode => _themeMode;

  /// Loads and applies light/dark theme JSONs and dimensions JSON.
  Future<void> loadThemes({
    required String lightThemeAsset,
    required String darkThemeAsset,
    required String dimensionsAsset,
    AssetBundle? bundle,
  }) async {
    final dimensions =
        await GlDimensions.loadFromAsset(dimensionsAsset, bundle: bundle);
    _lightTheme = await GlJsonThemeLoader.loadFromAsset(
      lightThemeAsset,
      dimensions: dimensions,
      bundle: bundle,
    );
    _darkTheme = await GlJsonThemeLoader.loadFromAsset(
      darkThemeAsset,
      dimensions: dimensions,
      bundle: bundle,
    );
    notifyListeners();
  }

  /// Switches the active theme by loading a theme JSON asset.
  Future<void> selectThemeAsset(
    String themeAsset, {
    required String dimensionsAsset,
    AssetBundle? bundle,
  }) async {
    final dimensions =
        await GlDimensions.loadFromAsset(dimensionsAsset, bundle: bundle);
    final loaded = await GlJsonThemeLoader.loadFromAsset(
      themeAsset,
      dimensions: dimensions,
      bundle: bundle,
    );
    if (loaded.brightness == Brightness.dark) {
      _darkTheme = loaded;
      _themeMode = ThemeMode.dark;
    } else {
      _lightTheme = loaded;
      _themeMode = ThemeMode.light;
    }
    notifyListeners();
  }

  /// Updates the [ThemeMode].
  void setThemeMode(ThemeMode mode) {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
  }
}
