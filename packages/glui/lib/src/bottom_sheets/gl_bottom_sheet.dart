import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';

/// Bottom sheet helpers with Gluvia styling.
abstract final class GlBottomSheet {
  /// Shows a modal bottom sheet with a rounded top and localized [title].
  static Future<T?> show<T>(
    BuildContext context, {
    required String title,
    required Widget child,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) => Padding(
        padding: const EdgeInsets.fromLTRB(
          GlSpacing.lg,
          GlSpacing.lg,
          GlSpacing.lg,
          GlSpacing.xl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(sheetContext).textTheme.titleLarge,
            ),
            const SizedBox(height: GlSpacing.md),
            Flexible(child: child),
          ],
        ),
      ),
    );
  }
}
