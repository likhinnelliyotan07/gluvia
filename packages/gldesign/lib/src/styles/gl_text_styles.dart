import 'package:flutter/material.dart';

import '../tokens/gl_colors.dart';
import '../tokens/gl_typography.dart';

/// Composed text styles built from [GlTypography] and [GlColors].
///
/// Prefer `Theme.of(context).textTheme` (populated by [GlTypography]) for
/// standard component text; these constants cover cases that need an exact
/// token combination.
abstract final class GlTextStyles {
  /// Card title style (light mode default).
  static const TextStyle cardTitle = TextStyle(
    fontFamily: GlTypography.fontFamily,
    fontSize: GlTypography.titleMediumSize,
    fontWeight: GlTypography.medium,
    color: GlColors.ink,
  );

  /// Card supporting text style (light mode default).
  static const TextStyle cardSubtitle = TextStyle(
    fontFamily: GlTypography.fontFamily,
    fontSize: GlTypography.bodyMediumSize,
    fontWeight: GlTypography.regular,
    color: GlColors.inkSoft,
  );

  /// Badge label style.
  static const TextStyle badge = TextStyle(
    fontFamily: GlTypography.fontFamily,
    fontSize: GlTypography.labelMediumSize,
    fontWeight: GlTypography.medium,
    color: GlColors.ink,
  );

  /// Button label style.
  static const TextStyle button = TextStyle(
    fontFamily: GlTypography.fontFamily,
    fontSize: GlTypography.labelLargeSize,
    fontWeight: GlTypography.medium,
    color: GlColors.onBrand,
  );
}
