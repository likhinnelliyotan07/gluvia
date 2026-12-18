import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';

import '../buttons/gl_outlined_button.dart';

/// Error state placeholder with an optional retry action. Strings are
/// localized by the caller.
class GlErrorState extends StatelessWidget {
  /// Creates an error state.
  const GlErrorState({
    super.key,
    required this.message,
    required this.retryLabel,
    this.onRetry,
  });

  /// Localized error message.
  final String message;

  /// Localized retry button label.
  final String retryLabel;

  /// Retry action.
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(GlSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline,
              size: GlSizes.iconLg * 2,
              color: scheme.error,
            ),
            const SizedBox(height: GlSpacing.lg),
            Text(
              message,
              style: textTheme.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: GlSpacing.lg),
              GlOutlinedButton(
                label: retryLabel,
                onPressed: onRetry,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
