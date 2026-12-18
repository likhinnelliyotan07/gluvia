import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';
import 'package:glutils/glutils.dart';

import '../../domain/entities/consultation_record.dart';

/// Card presenting a single [ConsultationRecord].
class ConsultationRecordCard extends StatelessWidget {
  /// Creates the card.
  const ConsultationRecordCard({super.key, required this.item, this.onTap});

  /// The entity to render.
  final ConsultationRecord item;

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
