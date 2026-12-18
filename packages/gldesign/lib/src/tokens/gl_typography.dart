import 'package:flutter/material.dart';

import 'gl_colors.dart';

/// Typography tokens: font family, type scale, sizes, weights and heights.
abstract final class GlTypography {
  /// Primary font family.
  ///
  /// TODO(assets): bundle the Inter font files under each application's
  /// `assets/fonts` directory and register them in the app pubspec.
  static const String fontFamily = 'Inter';

  // ── Type scale sizes ─────────────────────────────────────────────────
  static const double displayLargeSize = 57;
  static const double displayMediumSize = 45;
  static const double displaySmallSize = 36;
  static const double headlineLargeSize = 32;
  static const double headlineMediumSize = 28;
  static const double headlineSmallSize = 24;
  static const double titleLargeSize = 22;
  static const double titleMediumSize = 16;
  static const double titleSmallSize = 14;
  static const double bodyLargeSize = 16;
  static const double bodyMediumSize = 14;
  static const double bodySmallSize = 12;
  static const double labelLargeSize = 14;
  static const double labelMediumSize = 12;
  static const double labelSmallSize = 11;

  // ── Weights ──────────────────────────────────────────────────────────
  static const FontWeight regular = FontWeight.w400;
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight semibold = FontWeight.w600;
  static const FontWeight bold = FontWeight.w700;

  // ── Line heights ─────────────────────────────────────────────────────
  static const double displayHeight = 1.12;
  static const double headlineHeight = 1.25;
  static const double bodyHeight = 1.5;
  static const double labelHeight = 1.33;

  // ── Base styles (colorless) ──────────────────────────────────────────
  static const TextStyle displayLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: displayLargeSize,
    fontWeight: regular,
    height: displayHeight,
  );
  static const TextStyle displayMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: displayMediumSize,
    fontWeight: regular,
    height: displayHeight,
  );
  static const TextStyle displaySmall = TextStyle(
    fontFamily: fontFamily,
    fontSize: displaySmallSize,
    fontWeight: regular,
    height: displayHeight,
  );
  static const TextStyle headlineLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: headlineLargeSize,
    fontWeight: regular,
    height: headlineHeight,
  );
  static const TextStyle headlineMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: headlineMediumSize,
    fontWeight: regular,
    height: headlineHeight,
  );
  static const TextStyle headlineSmall = TextStyle(
    fontFamily: fontFamily,
    fontSize: headlineSmallSize,
    fontWeight: medium,
    height: headlineHeight,
  );
  static const TextStyle titleLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: titleLargeSize,
    fontWeight: medium,
  );
  static const TextStyle titleMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: titleMediumSize,
    fontWeight: medium,
  );
  static const TextStyle titleSmall = TextStyle(
    fontFamily: fontFamily,
    fontSize: titleSmallSize,
    fontWeight: medium,
  );
  static const TextStyle bodyLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: bodyLargeSize,
    fontWeight: regular,
    height: bodyHeight,
  );
  static const TextStyle bodyMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: bodyMediumSize,
    fontWeight: regular,
    height: bodyHeight,
  );
  static const TextStyle bodySmall = TextStyle(
    fontFamily: fontFamily,
    fontSize: bodySmallSize,
    fontWeight: regular,
    height: bodyHeight,
  );
  static const TextStyle labelLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: labelLargeSize,
    fontWeight: medium,
    height: labelHeight,
  );
  static const TextStyle labelMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: labelMediumSize,
    fontWeight: medium,
    height: labelHeight,
  );
  static const TextStyle labelSmall = TextStyle(
    fontFamily: fontFamily,
    fontSize: labelSmallSize,
    fontWeight: medium,
    height: labelHeight,
  );

  /// Text theme for light brightness.
  static TextTheme lightTextTheme() => _theme(GlColors.ink, GlColors.inkSoft);

  /// Text theme for dark brightness.
  static TextTheme darkTextTheme() =>
      _theme(GlColors.inkDark, GlColors.inkSoftDark);

  static TextTheme _theme(Color foreground, Color muted) => TextTheme(
        displayLarge: displayLarge.copyWith(color: foreground),
        displayMedium: displayMedium.copyWith(color: foreground),
        displaySmall: displaySmall.copyWith(color: foreground),
        headlineLarge: headlineLarge.copyWith(color: foreground),
        headlineMedium: headlineMedium.copyWith(color: foreground),
        headlineSmall: headlineSmall.copyWith(color: foreground),
        titleLarge: titleLarge.copyWith(color: foreground),
        titleMedium: titleMedium.copyWith(color: foreground),
        titleSmall: titleSmall.copyWith(color: foreground),
        bodyLarge: bodyLarge.copyWith(color: foreground),
        bodyMedium: bodyMedium.copyWith(color: foreground),
        bodySmall: bodySmall.copyWith(color: muted),
        labelLarge: labelLarge.copyWith(color: foreground),
        labelMedium: labelMedium.copyWith(color: muted),
        labelSmall: labelSmall.copyWith(color: muted),
      );
}
