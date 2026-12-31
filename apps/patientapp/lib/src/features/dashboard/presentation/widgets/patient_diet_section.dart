import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';

import '../../domain/entities/patient_home_summary.dart';

/// Today's diet tracking list with "+ Add Food" and per-entry delete.
class PatientDietSection extends StatelessWidget {
  /// Creates a [PatientDietSection].
  const PatientDietSection({
    super.key,
    required this.logs,
    required this.onAddFood,
    required this.onDeleteLog,
  });

  final List<DietLogEntry> logs;
  final VoidCallback onAddFood;
  final ValueChanged<String> onDeleteLog;

  @override
  Widget build(BuildContext context) {
    final dims = GlDimensions.of(context);
    final l10n = GlJsonLocalizations.of(context);
    final splashTheme = GlSplashThemeExtension.of(context);
    final scheme = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.all(dims.spacingMd),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(dims.radiusLg),
        border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.6)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                l10n.translate('homeDietTitle'),
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: splashTheme.taglineColor,
                ),
              ),
              const Spacer(),
              FilledButton(
                onPressed: onAddFood,
                style: FilledButton.styleFrom(
                  backgroundColor: splashTheme.buttonBackground,
                  foregroundColor: splashTheme.buttonForeground,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(dims.radiusPill),
                  ),
                ),
                child: Text(
                  l10n.translate('homeAddFood'),
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: dims.spacingSm + 2),
          if (logs.isEmpty)
            Padding(
              padding: EdgeInsets.symmetric(vertical: dims.spacingMd),
              child: Text(
                l10n.translate('homeNoFoodLogs'),
                style:
                    TextStyle(fontSize: 13.5, color: scheme.onSurfaceVariant),
              ),
            )
          else
            for (final log in logs)
              _DietLogTile(
                entry: log,
                onDelete: () => onDeleteLog(log.id),
              ),
        ],
      ),
    );
  }
}

class _DietLogTile extends StatelessWidget {
  const _DietLogTile({required this.entry, required this.onDelete});

  final DietLogEntry entry;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final splashTheme = GlSplashThemeExtension.of(context);
    final scheme = Theme.of(context).colorScheme;

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        radius: 18,
        backgroundColor: splashTheme.blobColor1,
        child: Icon(Icons.restaurant, size: 18, color: splashTheme.titleColor),
      ),
      title: Text(
        entry.foodName,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: splashTheme.taglineColor,
        ),
      ),
      subtitle: Text(
        '${entry.mealType.toUpperCase()} • ${entry.servings}x • '
        'C ${entry.carbsG.round()}g  P ${entry.proteinG.round()}g  F ${entry.fatG.round()}g',
        style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '${entry.calories.round()} kcal',
            style: TextStyle(
              fontWeight: FontWeight.w700,
              color: splashTheme.titleColor,
            ),
          ),
          IconButton(
            icon: Icon(Icons.delete_outline, size: 18, color: scheme.error),
            onPressed: onDelete,
          ),
        ],
      ),
    );
  }
}
