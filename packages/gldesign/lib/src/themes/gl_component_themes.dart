import 'package:flutter/material.dart';

import '../styles/gl_input_styles.dart';
import '../tokens/gl_sizes.dart';
import '../tokens/gl_typography.dart';

/// Theme data for shared Material components, fully token-driven.
abstract final class GlComponentThemes {
  /// App bar theme.
  static AppBarTheme appBarTheme(ColorScheme scheme) => AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontFamily: GlTypography.fontFamily,
          fontSize: GlTypography.titleLargeSize,
          fontWeight: GlTypography.medium,
          color: scheme.onSurface,
        ),
      );

  /// Input decoration theme.
  static InputDecorationTheme inputDecorationTheme(ColorScheme scheme) =>
      GlInputStyles.theme(scheme);

  /// Elevated button theme.
  static ElevatedButtonThemeData elevatedButtonTheme(ColorScheme scheme) =>
      ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          minimumSize: const Size(GlSizes.touchTarget, GlSizes.buttonHeight),
        ),
      );

  /// Outlined button theme.
  static OutlinedButtonThemeData outlinedButtonTheme(ColorScheme scheme) =>
      OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: scheme.primary,
          minimumSize: const Size(GlSizes.touchTarget, GlSizes.buttonHeight),
          side: BorderSide(color: scheme.primary),
        ),
      );

  /// Text button theme.
  static TextButtonThemeData textButtonTheme(ColorScheme scheme) =>
      TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: scheme.primary),
      );

  /// Navigation bar (mobile) theme.
  static NavigationBarThemeData navigationBarTheme(ColorScheme scheme) =>
      NavigationBarThemeData(
        height: GlSizes.navBarHeight,
        backgroundColor: scheme.surface,
        indicatorColor: scheme.primaryContainer,
        labelTextStyle: WidgetStatePropertyAll<TextStyle>(
          TextStyle(
            fontFamily: GlTypography.fontFamily,
            fontSize: GlTypography.labelMediumSize,
            fontWeight: GlTypography.medium,
            color: scheme.onSurface,
          ),
        ),
      );

  /// Navigation rail (tablet/desktop) theme.
  static NavigationRailThemeData navigationRailTheme(ColorScheme scheme) =>
      NavigationRailThemeData(
        backgroundColor: scheme.surface,
        indicatorColor: scheme.primaryContainer,
        selectedIconTheme: IconThemeData(color: scheme.onPrimaryContainer),
        unselectedIconTheme: IconThemeData(color: scheme.onSurfaceVariant),
        selectedLabelTextStyle: TextStyle(color: scheme.onSurface),
        unselectedLabelTextStyle: TextStyle(color: scheme.onSurfaceVariant),
      );
}
