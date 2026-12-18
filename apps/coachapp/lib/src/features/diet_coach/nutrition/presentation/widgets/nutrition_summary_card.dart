import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';
import 'package:glutils/glutils.dart';

import '../../domain/entities/nutrition_summary.dart';

/// Card presenting a single [NutritionSummary].
class NutritionSummaryCard extends StatelessWidget {
  /// Creates the card.
  const NutritionSummaryCard({super.key, required this.item, this.onTap});

  /// The entity to render.
  final NutritionSummary item;

  /// Optional tap action.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final locale = Localizations.localeOf(context).toString();
    return GlCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(item.title, style: textTheme.titleMedium),
          if (item.description != null) ...[
            const SizedBox(height: GlSpacing.xs),
            Text(
              item.description!,
              style: textTheme.bodyMedium,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
          const SizedBox(height: GlSpacing.sm),
          Text(
            GlDateFormatter.formatDate(item.updatedAt, locale: locale),
            style: textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
