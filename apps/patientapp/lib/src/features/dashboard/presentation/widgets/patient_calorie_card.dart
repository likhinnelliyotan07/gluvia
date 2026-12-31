import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';

import '../../domain/entities/patient_home_summary.dart';

/// Displays exact daily calorie & macro progress calculated from patient
/// weight, target weight, and today's `diet_logs`.
class PatientCalorieCard extends StatelessWidget {
  /// Creates a [PatientCalorieCard].
  const PatientCalorieCard({
    super.key,
    required this.summary,
    required this.onSetWeightTarget,
  });

  final PatientHomeSummary summary;
  final VoidCallback onSetWeightTarget;

  @override
  Widget build(BuildContext context) {
    final dims = GlDimensions.of(context);
    final l10n = GlJsonLocalizations.of(context);
    final splashTheme = GlSplashThemeExtension.of(context);
    final scheme = Theme.of(context).colorScheme;

    final targetKcal = summary.targets.targetCalories;
    final consumedKcal = summary.consumedCalories;
    final remaining = summary.remainingCalories;
    final hasTarget = targetKcal > 0;
    final progress =
        hasTarget ? (consumedKcal / targetKcal).clamp(0.0, 1.0) : 0.0;

    return Container(
      padding: EdgeInsets.all(dims.spacingMd + 4),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(dims.radiusLg),
        border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.6)),
        boxShadow: [
          BoxShadow(
            color: splashTheme.buttonBackground.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                l10n.translate('homeCalorieTitle'),
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: splashTheme.taglineColor,
                ),
              ),
              const Spacer(),
              if (hasTarget)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: (remaining >= 0
                            ? splashTheme.buttonBackground
                            : scheme.error)
                        .withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(dims.radiusPill),
                  ),
                  child: Text(
                    remaining >= 0
                        ? l10n.translate(
                            'homeRemaining',
                            params: {'kcal': remaining.round().toString()},
                          )
                        : l10n.translate(
                            'homeOverTarget',
                            params: {'kcal': (-remaining).round().toString()},
                          ),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: remaining >= 0
                          ? splashTheme.titleColor
                          : scheme.error,
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(height: dims.spacingSm + 2),
          if (!hasTarget)
            InkWell(
              onTap: onSetWeightTarget,
              child: Text(
                l10n.translate('homeSetWeightPrompt'),
                style: TextStyle(
                  fontSize: 13.5,
                  color: splashTheme.titleColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            )
          else ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  '${consumedKcal.round()}',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                    color: splashTheme.taglineColor,
                  ),
                ),
                Text(
                  ' / ${targetKcal.round()} kcal',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            SizedBox(height: dims.spacingSm),
            ClipRRect(
              borderRadius: BorderRadius.circular(dims.radiusPill),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                backgroundColor: splashTheme.blobColor1,
                valueColor:
                    AlwaysStoppedAnimation(splashTheme.buttonBackground),
              ),
            ),
            SizedBox(height: dims.spacingMd),
            Row(
              children: [
                Expanded(
                  child: _MacroBar(
                    label: l10n.translate('homeCarbs'),
                    consumed: summary.consumedCarbsG,
                    target: summary.targets.targetCarbsG,
                    color: splashTheme.buttonBackground,
                  ),
                ),
                SizedBox(width: dims.spacingSm + 4),
                Expanded(
                  child: _MacroBar(
                    label: l10n.translate('homeProtein'),
                    consumed: summary.consumedProteinG,
                    target: summary.targets.targetProteinG,
                    color: splashTheme.logoSecondary,
                  ),
                ),
                SizedBox(width: dims.spacingSm + 4),
                Expanded(
                  child: _MacroBar(
                    label: l10n.translate('homeFat'),
                    consumed: summary.consumedFatG,
                    target: summary.targets.targetFatG,
                    color: GlColors.warning,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _MacroBar extends StatelessWidget {
  const _MacroBar({
    required this.label,
    required this.consumed,
    required this.target,
    required this.color,
  });

  final String label;
  final double consumed;
  final double target;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final ratio = target > 0 ? (consumed / target).clamp(0.0, 1.0) : 0.0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 4),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: LinearProgressIndicator(
            value: ratio,
            minHeight: 5,
            backgroundColor: color.withValues(alpha: 0.16),
            valueColor: AlwaysStoppedAnimation(color),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          '${consumed.round()}/${target.round()}g',
          style: TextStyle(
            fontSize: 11.5,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
