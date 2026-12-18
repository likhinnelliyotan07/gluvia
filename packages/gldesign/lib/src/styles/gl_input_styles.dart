import 'package:flutter/material.dart';

import '../tokens/gl_radius.dart';
import '../tokens/gl_sizes.dart';
import '../tokens/gl_spacing.dart';

/// Shared input decorations and themes built from design tokens.
abstract final class GlInputStyles {
  static OutlineInputBorder _border(Color color) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(GlRadius.md),
        borderSide: BorderSide(color: color),
      );

  /// Field-level decoration. [label]/[hint] must be localized by the caller.
  static InputDecoration field(
    BuildContext context, {
    String? label,
    String? hint,
    Widget? prefixIcon,
    Widget? suffixIcon,
    String? errorText,
  }) {
    final scheme = Theme.of(context).colorScheme;
    return InputDecoration(
      label: label != null ? Text(label) : null,
      hintText: hint,
      errorText: errorText,
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: scheme.surface,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: GlSpacing.md,
        vertical: GlSpacing.lg,
      ),
      constraints: const BoxConstraints(minHeight: GlSizes.inputHeight),
      border: _border(scheme.outline),
      enabledBorder: _border(scheme.outline),
      focusedBorder: _border(scheme.primary),
      errorBorder: _border(scheme.error),
      focusedErrorBorder: _border(scheme.error),
    );
  }

  /// Theme-level input decoration theme.
  static InputDecorationTheme theme(ColorScheme scheme) => InputDecorationTheme(
        filled: true,
        fillColor: scheme.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: GlSpacing.md,
          vertical: GlSpacing.lg,
        ),
        constraints: const BoxConstraints(minHeight: GlSizes.inputHeight),
        border: _border(scheme.outline),
        enabledBorder: _border(scheme.outline),
        focusedBorder: _border(scheme.primary),
        errorBorder: _border(scheme.error),
        focusedErrorBorder: _border(scheme.error),
      );
}
