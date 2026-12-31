import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';

import '../../domain/entities/patient_home_summary.dart';

/// Side-by-side Weight/Target card and Latest Glucose card.
class PatientWeightGlucoseRow extends StatelessWidget {
  /// Creates a [PatientWeightGlucoseRow].
  const PatientWeightGlucoseRow({
    super.key,
    required this.summary,
    required this.onEditWeightTarget,
    required this.onLogGlucose,
  });

  final PatientHomeSummary summary;
  final VoidCallback onEditWeightTarget;
  final VoidCallback onLogGlucose;

  @override
  Widget build(BuildContext context) {
    final dims = GlDimensions.of(context);
    final l10n = GlJsonLocalizations.of(context);
    final splashTheme = GlSplashThemeExtension.of(context);

    final weightText = summary.weightKg != null
        ? '${summary.weightKg!.toStringAsFixed(1)} kg'
        : '--';
    final targetText = summary.targetWeightKg != null
        ? '${summary.targetWeightKg!.toStringAsFixed(1)} kg'
        : '--';

    final glucoseText = summary.latestGlucoseMgDl != null
        ? '${summary.latestGlucoseMgDl!.round()} mg/dL'
        : l10n.translate('homeNoGlucose');

    return Row(
      children: [
        Expanded(
          child: _MetricTile(
            title: l10n.translate('homeWeightCard'),
            actionLabel: l10n.translate('homeEditTarget'),
            onAction: onEditWeightTarget,
            icon: Icons.monitor_weight_outlined,
            accentColor: splashTheme.buttonBackground,
            primaryValue: weightText,
            secondaryValue:
                '${l10n.translate('homeTargetWeight')}: $targetText',
          ),
        ),
        SizedBox(width: dims.spacingSm + 4),
        Expanded(
          child: _MetricTile(
            title: l10n.translate('homeGlucoseCard'),
            actionLabel: l10n.translate('homeLogGlucose'),
            onAction: onLogGlucose,
            icon: Icons.water_drop_outlined,
            accentColor: splashTheme.logoSecondary,
            primaryValue: glucoseText,
            secondaryValue:
                '${summary.targetGlucoseMin}–${summary.targetGlucoseMax} mg/dL',
          ),
        ),
      ],
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.title,
    required this.actionLabel,
    required this.onAction,
    required this.icon,
    required this.accentColor,
    required this.primaryValue,
    required this.secondaryValue,
  });

  final String title;
  final String actionLabel;
  final VoidCallback onAction;
  final IconData icon;
  final Color accentColor;
  final String primaryValue;
  final String secondaryValue;

  @override
  Widget build(BuildContext context) {
    final dims = GlDimensions.of(context);
    final scheme = Theme.of(context).colorScheme;
    final splashTheme = GlSplashThemeExtension.of(context);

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
              Icon(icon, size: 18, color: accentColor),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  title,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
              InkWell(
                onTap: onAction,
                child: Text(
                  actionLabel,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: accentColor,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: dims.spacingSm),
          Text(
            primaryValue,
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w800,
              color: splashTheme.taglineColor,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            secondaryValue,
            style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
