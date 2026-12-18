import 'package:flutter/material.dart';

import '../tokens/gl_colors.dart';

/// Theme extension exposing Gluvia semantic colors not covered by
/// [ColorScheme] (e.g. glucose ranges).
@immutable
class GlPalette extends ThemeExtension<GlPalette> {
  /// Creates a palette.
  const GlPalette({
    required this.glucoseLow,
    required this.glucoseInRange,
    required this.glucoseHigh,
    required this.success,
    required this.warning,
    required this.info,
  });

  final Color glucoseLow;
  final Color glucoseInRange;
  final Color glucoseHigh;
  final Color success;
  final Color warning;
  final Color info;

  /// Light palette (sample values from [GlColors]).
  static const GlPalette light = GlPalette(
    glucoseLow: GlColors.glucoseLow,
    glucoseInRange: GlColors.glucoseInRange,
    glucoseHigh: GlColors.glucoseHigh,
    success: GlColors.success,
    warning: GlColors.warning,
    info: GlColors.info,
  );

  /// Dark palette (identical sample values; refine per theme as needed).
  static const GlPalette dark = light;

  @override
  GlPalette copyWith({
    Color? glucoseLow,
    Color? glucoseInRange,
    Color? glucoseHigh,
    Color? success,
    Color? warning,
    Color? info,
  }) =>
      GlPalette(
        glucoseLow: glucoseLow ?? this.glucoseLow,
        glucoseInRange: glucoseInRange ?? this.glucoseInRange,
        glucoseHigh: glucoseHigh ?? this.glucoseHigh,
        success: success ?? this.success,
        warning: warning ?? this.warning,
        info: info ?? this.info,
      );

  @override
  GlPalette lerp(GlPalette? other, double t) {
    if (other == null) return this;
    return GlPalette(
      glucoseLow: Color.lerp(glucoseLow, other.glucoseLow, t) ?? glucoseLow,
      glucoseInRange:
          Color.lerp(glucoseInRange, other.glucoseInRange, t) ?? glucoseInRange,
      glucoseHigh: Color.lerp(glucoseHigh, other.glucoseHigh, t) ?? glucoseHigh,
      success: Color.lerp(success, other.success, t) ?? success,
      warning: Color.lerp(warning, other.warning, t) ?? warning,
      info: Color.lerp(info, other.info, t) ?? info,
    );
  }
}
