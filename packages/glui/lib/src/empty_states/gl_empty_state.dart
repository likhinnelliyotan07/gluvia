import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';

/// Empty state placeholder. [title] and [message] are localized by the
/// caller.
class GlEmptyState extends StatelessWidget {
  /// Creates an empty state.
  const GlEmptyState({
    super.key,
    required this.title,
    required this.message,
    this.icon = Icons.inbox_outlined,
    this.action,
  });

  /// Localized title.
  final String title;

  /// Localized message.
  final String message;

  /// Leading icon.
  final IconData icon;

  /// Optional action widget (e.g. a localized `GlButton`).
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(GlSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: GlSizes.iconLg * 2,
              color: scheme.onSurfaceVariant,
            ),
            const SizedBox(height: GlSpacing.lg),
            Text(
              title,
              style: textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: GlSpacing.sm),
            Text(
              message,
              style: textTheme.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            if (action != null) ...[
              const SizedBox(height: GlSpacing.lg),
              action!,
            ],
          ],
        ),
      ),
    );
  }
}
