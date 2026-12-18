import 'package:flutter/material.dart';

/// Theme extension for splash screen visual tokens loaded from theme JSONs.
@immutable
class GlSplashThemeExtension extends ThemeExtension<GlSplashThemeExtension> {
  /// Creates a [GlSplashThemeExtension].
  const GlSplashThemeExtension({
    required this.backgroundTop,
    required this.backgroundBottom,
    required this.blobColor1,
    required this.blobColor2,
    required this.plusSymbolColor,
    required this.showMedicalPlus,
    required this.logoPrimary,
    required this.logoSecondary,
    required this.titleColor,
    required this.taglineColor,
    required this.descriptionColor,
    required this.buttonBackground,
    required this.buttonForeground,
  });

  /// Default patient-style splash theme fallback.
  static const GlSplashThemeExtension defaults = GlSplashThemeExtension(
    backgroundTop: Color(0xFFF3F7FF),
    backgroundBottom: Color(0xFFE3ECFF),
    blobColor1: Color(0xFFDCE7FE),
    blobColor2: Color(0xFFE8F0FF),
    plusSymbolColor: Color(0xFFBBD4F8),
    showMedicalPlus: false,
    logoPrimary: Color(0xFF2868C7),
    logoSecondary: Color(0xFF42A86C),
    titleColor: Color(0xFF1E5BB8),
    taglineColor: Color(0xFF1B2430),
    descriptionColor: Color(0xFF2D3748),
    buttonBackground: Color(0xFF2667C9),
    buttonForeground: Color(0xFFFFFFFF),
  );

  final Color backgroundTop;
  final Color backgroundBottom;
  final Color blobColor1;
  final Color blobColor2;
  final Color plusSymbolColor;
  final bool showMedicalPlus;
  final Color logoPrimary;
  final Color logoSecondary;
  final Color titleColor;
  final Color taglineColor;
  final Color descriptionColor;
  final Color buttonBackground;
  final Color buttonForeground;

  /// Convenience accessor from [BuildContext].
  static GlSplashThemeExtension of(BuildContext context) =>
      Theme.of(context).extension<GlSplashThemeExtension>() ?? defaults;

  /// Parses [GlSplashThemeExtension] from a JSON map.
  factory GlSplashThemeExtension.fromJson(
    Map<String, dynamic> json, {
    GlSplashThemeExtension fallback = defaults,
  }) {
    return GlSplashThemeExtension(
      backgroundTop:
          _parseColor(json['backgroundTop']) ?? fallback.backgroundTop,
      backgroundBottom:
          _parseColor(json['backgroundBottom']) ?? fallback.backgroundBottom,
      blobColor1: _parseColor(json['blobColor1']) ?? fallback.blobColor1,
      blobColor2: _parseColor(json['blobColor2']) ?? fallback.blobColor2,
      plusSymbolColor:
          _parseColor(json['plusSymbolColor']) ?? fallback.plusSymbolColor,
      showMedicalPlus: json['showMedicalPlus'] is bool
          ? json['showMedicalPlus'] as bool
          : fallback.showMedicalPlus,
      logoPrimary: _parseColor(json['logoPrimary']) ?? fallback.logoPrimary,
      logoSecondary:
          _parseColor(json['logoSecondary']) ?? fallback.logoSecondary,
      titleColor: _parseColor(json['titleColor']) ?? fallback.titleColor,
      taglineColor: _parseColor(json['taglineColor']) ?? fallback.taglineColor,
      descriptionColor:
          _parseColor(json['descriptionColor']) ?? fallback.descriptionColor,
      buttonBackground:
          _parseColor(json['buttonBackground']) ?? fallback.buttonBackground,
      buttonForeground:
          _parseColor(json['buttonForeground']) ?? fallback.buttonForeground,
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

  @override
  GlSplashThemeExtension copyWith({
    Color? backgroundTop,
    Color? backgroundBottom,
    Color? blobColor1,
    Color? blobColor2,
    Color? plusSymbolColor,
    bool? showMedicalPlus,
    Color? logoPrimary,
    Color? logoSecondary,
    Color? titleColor,
    Color? taglineColor,
    Color? descriptionColor,
    Color? buttonBackground,
    Color? buttonForeground,
  }) =>
      GlSplashThemeExtension(
        backgroundTop: backgroundTop ?? this.backgroundTop,
        backgroundBottom: backgroundBottom ?? this.backgroundBottom,
        blobColor1: blobColor1 ?? this.blobColor1,
        blobColor2: blobColor2 ?? this.blobColor2,
        plusSymbolColor: plusSymbolColor ?? this.plusSymbolColor,
        showMedicalPlus: showMedicalPlus ?? this.showMedicalPlus,
        logoPrimary: logoPrimary ?? this.logoPrimary,
        logoSecondary: logoSecondary ?? this.logoSecondary,
        titleColor: titleColor ?? this.titleColor,
        taglineColor: taglineColor ?? this.taglineColor,
        descriptionColor: descriptionColor ?? this.descriptionColor,
        buttonBackground: buttonBackground ?? this.buttonBackground,
        buttonForeground: buttonForeground ?? this.buttonForeground,
      );

  @override
  GlSplashThemeExtension lerp(GlSplashThemeExtension? other, double t) {
    if (other == null) return this;
    return GlSplashThemeExtension(
      backgroundTop:
          Color.lerp(backgroundTop, other.backgroundTop, t) ?? backgroundTop,
      backgroundBottom:
          Color.lerp(backgroundBottom, other.backgroundBottom, t) ??
              backgroundBottom,
      blobColor1: Color.lerp(blobColor1, other.blobColor1, t) ?? blobColor1,
      blobColor2: Color.lerp(blobColor2, other.blobColor2, t) ?? blobColor2,
      plusSymbolColor: Color.lerp(plusSymbolColor, other.plusSymbolColor, t) ??
          plusSymbolColor,
      showMedicalPlus: t < 0.5 ? showMedicalPlus : other.showMedicalPlus,
      logoPrimary:
          Color.lerp(logoPrimary, other.logoPrimary, t) ?? logoPrimary,
      logoSecondary:
          Color.lerp(logoSecondary, other.logoSecondary, t) ?? logoSecondary,
      titleColor: Color.lerp(titleColor, other.titleColor, t) ?? titleColor,
      taglineColor:
          Color.lerp(taglineColor, other.taglineColor, t) ?? taglineColor,
      descriptionColor:
          Color.lerp(descriptionColor, other.descriptionColor, t) ??
              descriptionColor,
      buttonBackground:
          Color.lerp(buttonBackground, other.buttonBackground, t) ??
              buttonBackground,
      buttonForeground:
          Color.lerp(buttonForeground, other.buttonForeground, t) ??
              buttonForeground,
    );
  }
}
