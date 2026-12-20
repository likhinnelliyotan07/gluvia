import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// File-driven dimension tokens loaded from `assets/dimensions/dimensions.json`.
///
/// Exposed as a [ThemeExtension] so widgets read all paddings, spacings,
/// font sizes, radii, icon sizes, and illustration dimensions from the active
/// theme instead of hardcoding numeric literals.
@immutable
class GlDimensions extends ThemeExtension<GlDimensions> {
  /// Creates a [GlDimensions] instance.
  const GlDimensions({
    this.spacingXs = 4,
    this.spacingSm = 8,
    this.spacingMd = 16,
    this.spacingLg = 24,
    this.spacingXl = 32,
    this.spacingXxl = 48,
    this.spacingXxxl = 64,
    this.radiusSm = 8,
    this.radiusMd = 12,
    this.radiusLg = 16,
    this.radiusPill = 999,
    this.splashHorizontalPadding = 28,
    this.splashTopPadding = 28,
    this.splashBottomPadding = 32,
    this.splashLogoSize = 68,
    this.splashLogoToTitleSpacing = 12,
    this.splashTitleFontSize = 34,
    this.splashTaglineFontSize = 17,
    this.splashDescriptionFontSize = 15,
    this.splashTitleToTaglineSpacing = 6,
    this.splashTaglineToDescriptionSpacing = 16,
    this.splashDescriptionToIllustrationSpacing = 8,
    this.splashIllustrationMaxHeight = 320,
    this.splashIllustrationToButtonSpacing = 16,
    this.splashButtonWidth = 224,
    this.splashButtonHeight = 52,
    this.splashButtonFontSize = 17,
    this.splashButtonIconSize = 20,
    this.splashButtonIconSpacing = 8,
    this.splashMaxContentWidth = 420,
    this.splashLanguageChipHeight = 30,
    this.splashLanguageChipFontSize = 12,
    this.splashLanguageChipSpacing = 6,
    this.authHorizontalPadding = 24,
    this.authTopPadding = 12,
    this.authBottomPadding = 24,
    this.authLogoSize = 54,
    this.authBrandFontSize = 28,
    this.authTaglineFontSize = 14.5,
    this.authIllustrationHeight = 172,
    this.authHeadingFontSize = 24,
    this.authSubheadingFontSize = 14,
    this.authFieldHeight = 50,
    this.authFieldRadius = 14,
    this.authButtonHeight = 50,
    this.authSocialButtonHeight = 46,
    this.authMaxContentWidth = 420,
  });

  /// Default dimension values used as fallback when no JSON is loaded.
  static const GlDimensions defaults = GlDimensions();

  final double spacingXs;
  final double spacingSm;
  final double spacingMd;
  final double spacingLg;
  final double spacingXl;
  final double spacingXxl;
  final double spacingXxxl;

  final double radiusSm;
  final double radiusMd;
  final double radiusLg;
  final double radiusPill;

  final double splashHorizontalPadding;
  final double splashTopPadding;
  final double splashBottomPadding;
  final double splashLogoSize;
  final double splashLogoToTitleSpacing;
  final double splashTitleFontSize;
  final double splashTaglineFontSize;
  final double splashDescriptionFontSize;
  final double splashTitleToTaglineSpacing;
  final double splashTaglineToDescriptionSpacing;
  final double splashDescriptionToIllustrationSpacing;
  final double splashIllustrationMaxHeight;
  final double splashIllustrationToButtonSpacing;
  final double splashButtonWidth;
  final double splashButtonHeight;
  final double splashButtonFontSize;
  final double splashButtonIconSize;
  final double splashButtonIconSpacing;
  final double splashMaxContentWidth;
  final double splashLanguageChipHeight;
  final double splashLanguageChipFontSize;
  final double splashLanguageChipSpacing;

  final double authHorizontalPadding;
  final double authTopPadding;
  final double authBottomPadding;
  final double authLogoSize;
  final double authBrandFontSize;
  final double authTaglineFontSize;
  final double authIllustrationHeight;
  final double authHeadingFontSize;
  final double authSubheadingFontSize;
  final double authFieldHeight;
  final double authFieldRadius;
  final double authButtonHeight;
  final double authSocialButtonHeight;
  final double authMaxContentWidth;

  /// Parses [GlDimensions] from a decoded JSON map.
  factory GlDimensions.fromJson(Map<String, dynamic> json) {
    final spacing = _map(json['spacing']);
    final radius = _map(json['radius']);
    final splash = _map(json['splash']);
    final auth = _map(json['auth']);
    return GlDimensions(
      spacingXs: _num(spacing['xs'], defaults.spacingXs),
      spacingSm: _num(spacing['sm'], defaults.spacingSm),
      spacingMd: _num(spacing['md'], defaults.spacingMd),
      spacingLg: _num(spacing['lg'], defaults.spacingLg),
      spacingXl: _num(spacing['xl'], defaults.spacingXl),
      spacingXxl: _num(spacing['xxl'], defaults.spacingXxl),
      spacingXxxl: _num(spacing['xxxl'], defaults.spacingXxxl),
      radiusSm: _num(radius['sm'], defaults.radiusSm),
      radiusMd: _num(radius['md'], defaults.radiusMd),
      radiusLg: _num(radius['lg'], defaults.radiusLg),
      radiusPill: _num(radius['pill'], defaults.radiusPill),
      splashHorizontalPadding: _num(
        splash['horizontalPadding'],
        defaults.splashHorizontalPadding,
      ),
      splashTopPadding: _num(splash['topPadding'], defaults.splashTopPadding),
      splashBottomPadding:
          _num(splash['bottomPadding'], defaults.splashBottomPadding),
      splashLogoSize: _num(splash['logoSize'], defaults.splashLogoSize),
      splashLogoToTitleSpacing: _num(
        splash['logoToTitleSpacing'],
        defaults.splashLogoToTitleSpacing,
      ),
      splashTitleFontSize:
          _num(splash['titleFontSize'], defaults.splashTitleFontSize),
      splashTaglineFontSize:
          _num(splash['taglineFontSize'], defaults.splashTaglineFontSize),
      splashDescriptionFontSize: _num(
        splash['descriptionFontSize'],
        defaults.splashDescriptionFontSize,
      ),
      splashTitleToTaglineSpacing: _num(
        splash['titleToTaglineSpacing'],
        defaults.splashTitleToTaglineSpacing,
      ),
      splashTaglineToDescriptionSpacing: _num(
        splash['taglineToDescriptionSpacing'],
        defaults.splashTaglineToDescriptionSpacing,
      ),
      splashDescriptionToIllustrationSpacing: _num(
        splash['descriptionToIllustrationSpacing'],
        defaults.splashDescriptionToIllustrationSpacing,
      ),
      splashIllustrationMaxHeight: _num(
        splash['illustrationMaxHeight'],
        defaults.splashIllustrationMaxHeight,
      ),
      splashIllustrationToButtonSpacing: _num(
        splash['illustrationToButtonSpacing'],
        defaults.splashIllustrationToButtonSpacing,
      ),
      splashButtonWidth:
          _num(splash['buttonWidth'], defaults.splashButtonWidth),
      splashButtonHeight:
          _num(splash['buttonHeight'], defaults.splashButtonHeight),
      splashButtonFontSize:
          _num(splash['buttonFontSize'], defaults.splashButtonFontSize),
      splashButtonIconSize:
          _num(splash['buttonIconSize'], defaults.splashButtonIconSize),
      splashButtonIconSpacing: _num(
        splash['buttonIconSpacing'],
        defaults.splashButtonIconSpacing,
      ),
      splashMaxContentWidth:
          _num(splash['maxContentWidth'], defaults.splashMaxContentWidth),
      splashLanguageChipHeight: _num(
        splash['languageChipHeight'],
        defaults.splashLanguageChipHeight,
      ),
      splashLanguageChipFontSize: _num(
        splash['languageChipFontSize'],
        defaults.splashLanguageChipFontSize,
      ),
      splashLanguageChipSpacing: _num(
        splash['languageChipSpacing'],
        defaults.splashLanguageChipSpacing,
      ),
      authHorizontalPadding:
          _num(auth['horizontalPadding'], defaults.authHorizontalPadding),
      authTopPadding: _num(auth['topPadding'], defaults.authTopPadding),
      authBottomPadding:
          _num(auth['bottomPadding'], defaults.authBottomPadding),
      authLogoSize: _num(auth['logoSize'], defaults.authLogoSize),
      authBrandFontSize:
          _num(auth['brandFontSize'], defaults.authBrandFontSize),
      authTaglineFontSize:
          _num(auth['taglineFontSize'], defaults.authTaglineFontSize),
      authIllustrationHeight:
          _num(auth['illustrationHeight'], defaults.authIllustrationHeight),
      authHeadingFontSize:
          _num(auth['headingFontSize'], defaults.authHeadingFontSize),
      authSubheadingFontSize:
          _num(auth['subheadingFontSize'], defaults.authSubheadingFontSize),
      authFieldHeight: _num(auth['fieldHeight'], defaults.authFieldHeight),
      authFieldRadius: _num(auth['fieldRadius'], defaults.authFieldRadius),
      authButtonHeight: _num(auth['buttonHeight'], defaults.authButtonHeight),
      authSocialButtonHeight:
          _num(auth['socialButtonHeight'], defaults.authSocialButtonHeight),
      authMaxContentWidth:
          _num(auth['maxContentWidth'], defaults.authMaxContentWidth),
    );
  }

  /// Loads [GlDimensions] from a bundled JSON asset.
  ///
  /// Falls back to [defaults] if the asset cannot be loaded.
  static Future<GlDimensions> loadFromAsset(
    String assetPath, {
    AssetBundle? bundle,
  }) async {
    try {
      final raw = await (bundle ?? rootBundle).loadString(assetPath);
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return GlDimensions.fromJson(decoded);
    } catch (_) {
      return defaults;
    }
  }

  /// Convenience accessor from [BuildContext].
  static GlDimensions of(BuildContext context) =>
      Theme.of(context).extension<GlDimensions>() ?? defaults;

  static Map<String, dynamic> _map(Object? value) =>
      value is Map<String, dynamic> ? value : const <String, dynamic>{};

  static double _num(Object? value, double fallback) =>
      value is num ? value.toDouble() : fallback;

  @override
  GlDimensions copyWith({
    double? spacingXs,
    double? spacingSm,
    double? spacingMd,
    double? spacingLg,
    double? spacingXl,
    double? spacingXxl,
    double? spacingXxxl,
    double? radiusSm,
    double? radiusMd,
    double? radiusLg,
    double? radiusPill,
    double? splashHorizontalPadding,
    double? splashTopPadding,
    double? splashBottomPadding,
    double? splashLogoSize,
    double? splashLogoToTitleSpacing,
    double? splashTitleFontSize,
    double? splashTaglineFontSize,
    double? splashDescriptionFontSize,
    double? splashTitleToTaglineSpacing,
    double? splashTaglineToDescriptionSpacing,
    double? splashDescriptionToIllustrationSpacing,
    double? splashIllustrationMaxHeight,
    double? splashIllustrationToButtonSpacing,
    double? splashButtonWidth,
    double? splashButtonHeight,
    double? splashButtonFontSize,
    double? splashButtonIconSize,
    double? splashButtonIconSpacing,
    double? splashMaxContentWidth,
    double? splashLanguageChipHeight,
    double? splashLanguageChipFontSize,
    double? splashLanguageChipSpacing,
    double? authHorizontalPadding,
    double? authTopPadding,
    double? authBottomPadding,
    double? authLogoSize,
    double? authBrandFontSize,
    double? authTaglineFontSize,
    double? authIllustrationHeight,
    double? authHeadingFontSize,
    double? authSubheadingFontSize,
    double? authFieldHeight,
    double? authFieldRadius,
    double? authButtonHeight,
    double? authSocialButtonHeight,
    double? authMaxContentWidth,
  }) =>
      GlDimensions(
        spacingXs: spacingXs ?? this.spacingXs,
        spacingSm: spacingSm ?? this.spacingSm,
        spacingMd: spacingMd ?? this.spacingMd,
        spacingLg: spacingLg ?? this.spacingLg,
        spacingXl: spacingXl ?? this.spacingXl,
        spacingXxl: spacingXxl ?? this.spacingXxl,
        spacingXxxl: spacingXxxl ?? this.spacingXxxl,
        radiusSm: radiusSm ?? this.radiusSm,
        radiusMd: radiusMd ?? this.radiusMd,
        radiusLg: radiusLg ?? this.radiusLg,
        radiusPill: radiusPill ?? this.radiusPill,
        splashHorizontalPadding:
            splashHorizontalPadding ?? this.splashHorizontalPadding,
        splashTopPadding: splashTopPadding ?? this.splashTopPadding,
        splashBottomPadding: splashBottomPadding ?? this.splashBottomPadding,
        splashLogoSize: splashLogoSize ?? this.splashLogoSize,
        splashLogoToTitleSpacing:
            splashLogoToTitleSpacing ?? this.splashLogoToTitleSpacing,
        splashTitleFontSize: splashTitleFontSize ?? this.splashTitleFontSize,
        splashTaglineFontSize:
            splashTaglineFontSize ?? this.splashTaglineFontSize,
        splashDescriptionFontSize:
            splashDescriptionFontSize ?? this.splashDescriptionFontSize,
        splashTitleToTaglineSpacing:
            splashTitleToTaglineSpacing ?? this.splashTitleToTaglineSpacing,
        splashTaglineToDescriptionSpacing: splashTaglineToDescriptionSpacing ??
            this.splashTaglineToDescriptionSpacing,
        splashDescriptionToIllustrationSpacing:
            splashDescriptionToIllustrationSpacing ??
                this.splashDescriptionToIllustrationSpacing,
        splashIllustrationMaxHeight:
            splashIllustrationMaxHeight ?? this.splashIllustrationMaxHeight,
        splashIllustrationToButtonSpacing: splashIllustrationToButtonSpacing ??
            this.splashIllustrationToButtonSpacing,
        splashButtonWidth: splashButtonWidth ?? this.splashButtonWidth,
        splashButtonHeight: splashButtonHeight ?? this.splashButtonHeight,
        splashButtonFontSize: splashButtonFontSize ?? this.splashButtonFontSize,
        splashButtonIconSize: splashButtonIconSize ?? this.splashButtonIconSize,
        splashButtonIconSpacing:
            splashButtonIconSpacing ?? this.splashButtonIconSpacing,
        splashMaxContentWidth:
            splashMaxContentWidth ?? this.splashMaxContentWidth,
        splashLanguageChipHeight:
            splashLanguageChipHeight ?? this.splashLanguageChipHeight,
        splashLanguageChipFontSize:
            splashLanguageChipFontSize ?? this.splashLanguageChipFontSize,
        splashLanguageChipSpacing:
            splashLanguageChipSpacing ?? this.splashLanguageChipSpacing,
        authHorizontalPadding:
            authHorizontalPadding ?? this.authHorizontalPadding,
        authTopPadding: authTopPadding ?? this.authTopPadding,
        authBottomPadding: authBottomPadding ?? this.authBottomPadding,
        authLogoSize: authLogoSize ?? this.authLogoSize,
        authBrandFontSize: authBrandFontSize ?? this.authBrandFontSize,
        authTaglineFontSize: authTaglineFontSize ?? this.authTaglineFontSize,
        authIllustrationHeight:
            authIllustrationHeight ?? this.authIllustrationHeight,
        authHeadingFontSize: authHeadingFontSize ?? this.authHeadingFontSize,
        authSubheadingFontSize:
            authSubheadingFontSize ?? this.authSubheadingFontSize,
        authFieldHeight: authFieldHeight ?? this.authFieldHeight,
        authFieldRadius: authFieldRadius ?? this.authFieldRadius,
        authButtonHeight: authButtonHeight ?? this.authButtonHeight,
        authSocialButtonHeight:
            authSocialButtonHeight ?? this.authSocialButtonHeight,
        authMaxContentWidth: authMaxContentWidth ?? this.authMaxContentWidth,
      );

  @override
  GlDimensions lerp(GlDimensions? other, double t) {
    if (other == null) return this;
    return GlDimensions(
      spacingXs: _lerp(spacingXs, other.spacingXs, t),
      spacingSm: _lerp(spacingSm, other.spacingSm, t),
      spacingMd: _lerp(spacingMd, other.spacingMd, t),
      spacingLg: _lerp(spacingLg, other.spacingLg, t),
      spacingXl: _lerp(spacingXl, other.spacingXl, t),
      spacingXxl: _lerp(spacingXxl, other.spacingXxl, t),
      spacingXxxl: _lerp(spacingXxxl, other.spacingXxxl, t),
      radiusSm: _lerp(radiusSm, other.radiusSm, t),
      radiusMd: _lerp(radiusMd, other.radiusMd, t),
      radiusLg: _lerp(radiusLg, other.radiusLg, t),
      radiusPill: _lerp(radiusPill, other.radiusPill, t),
      splashHorizontalPadding: _lerp(
        splashHorizontalPadding,
        other.splashHorizontalPadding,
        t,
      ),
      splashTopPadding: _lerp(splashTopPadding, other.splashTopPadding, t),
      splashBottomPadding:
          _lerp(splashBottomPadding, other.splashBottomPadding, t),
      splashLogoSize: _lerp(splashLogoSize, other.splashLogoSize, t),
      splashLogoToTitleSpacing: _lerp(
        splashLogoToTitleSpacing,
        other.splashLogoToTitleSpacing,
        t,
      ),
      splashTitleFontSize:
          _lerp(splashTitleFontSize, other.splashTitleFontSize, t),
      splashTaglineFontSize:
          _lerp(splashTaglineFontSize, other.splashTaglineFontSize, t),
      splashDescriptionFontSize:
          _lerp(splashDescriptionFontSize, other.splashDescriptionFontSize, t),
      splashTitleToTaglineSpacing: _lerp(
        splashTitleToTaglineSpacing,
        other.splashTitleToTaglineSpacing,
        t,
      ),
      splashTaglineToDescriptionSpacing: _lerp(
        splashTaglineToDescriptionSpacing,
        other.splashTaglineToDescriptionSpacing,
        t,
      ),
      splashDescriptionToIllustrationSpacing: _lerp(
        splashDescriptionToIllustrationSpacing,
        other.splashDescriptionToIllustrationSpacing,
        t,
      ),
      splashIllustrationMaxHeight: _lerp(
        splashIllustrationMaxHeight,
        other.splashIllustrationMaxHeight,
        t,
      ),
      splashIllustrationToButtonSpacing: _lerp(
        splashIllustrationToButtonSpacing,
        other.splashIllustrationToButtonSpacing,
        t,
      ),
      splashButtonWidth: _lerp(splashButtonWidth, other.splashButtonWidth, t),
      splashButtonHeight:
          _lerp(splashButtonHeight, other.splashButtonHeight, t),
      splashButtonFontSize:
          _lerp(splashButtonFontSize, other.splashButtonFontSize, t),
      splashButtonIconSize:
          _lerp(splashButtonIconSize, other.splashButtonIconSize, t),
      splashButtonIconSpacing: _lerp(
        splashButtonIconSpacing,
        other.splashButtonIconSpacing,
        t,
      ),
      splashMaxContentWidth:
          _lerp(splashMaxContentWidth, other.splashMaxContentWidth, t),
      splashLanguageChipHeight: _lerp(
        splashLanguageChipHeight,
        other.splashLanguageChipHeight,
        t,
      ),
      splashLanguageChipFontSize: _lerp(
        splashLanguageChipFontSize,
        other.splashLanguageChipFontSize,
        t,
      ),
      splashLanguageChipSpacing: _lerp(
        splashLanguageChipSpacing,
        other.splashLanguageChipSpacing,
        t,
      ),
      authHorizontalPadding:
          _lerp(authHorizontalPadding, other.authHorizontalPadding, t),
      authTopPadding: _lerp(authTopPadding, other.authTopPadding, t),
      authBottomPadding: _lerp(authBottomPadding, other.authBottomPadding, t),
      authLogoSize: _lerp(authLogoSize, other.authLogoSize, t),
      authBrandFontSize: _lerp(authBrandFontSize, other.authBrandFontSize, t),
      authTaglineFontSize:
          _lerp(authTaglineFontSize, other.authTaglineFontSize, t),
      authIllustrationHeight:
          _lerp(authIllustrationHeight, other.authIllustrationHeight, t),
      authHeadingFontSize:
          _lerp(authHeadingFontSize, other.authHeadingFontSize, t),
      authSubheadingFontSize:
          _lerp(authSubheadingFontSize, other.authSubheadingFontSize, t),
      authFieldHeight: _lerp(authFieldHeight, other.authFieldHeight, t),
      authFieldRadius: _lerp(authFieldRadius, other.authFieldRadius, t),
      authButtonHeight: _lerp(authButtonHeight, other.authButtonHeight, t),
      authSocialButtonHeight:
          _lerp(authSocialButtonHeight, other.authSocialButtonHeight, t),
      authMaxContentWidth:
          _lerp(authMaxContentWidth, other.authMaxContentWidth, t),
    );
  }

  static double _lerp(double a, double b, double t) => a + (b - a) * t;
}
