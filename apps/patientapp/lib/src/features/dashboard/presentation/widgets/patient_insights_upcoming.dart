import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';

import '../../domain/entities/patient_home_summary.dart';

/// Health Insights card computed from real glucose, weight, and diet data.
class PatientHealthInsightsCard extends StatelessWidget {
  /// Creates a [PatientHealthInsightsCard].
  const PatientHealthInsightsCard({
    super.key,
    required this.summary,
    required this.onViewDetails,
  });

  final PatientHomeSummary summary;
  final VoidCallback onViewDetails;

  @override
  Widget build(BuildContext context) {
    final splashTheme = GlSplashThemeExtension.of(context);
    final tir = summary.timeInRangePercent;
    final hasTarget = summary.targets.targetCalories > 0;
    final weightDelta = (summary.weightKg != null &&
            summary.targetWeightKg != null)
        ? (summary.weightKg! - summary.targetWeightKg!).abs().toStringAsFixed(1)
        : null;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Theme.of(context)
              .colorScheme
              .outlineVariant
              .withValues(alpha: 0.5),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.bar_chart,
                  size: 18, color: splashTheme.buttonBackground),
              const SizedBox(width: 6),
              Text(
                'Health Insights',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: splashTheme.taglineColor,
                ),
              ),
              const Spacer(),
              InkWell(
                onTap: onViewDetails,
                child: Text(
                  'View Details →',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: splashTheme.titleColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _InsightTile(
                  icon: Icons.show_chart,
                  iconBg: const Color(0xFFEEE8FF),
                  iconColor: const Color(0xFF7B4CE2),
                  title: tir == null ? 'Log glucose' : 'Time in range: $tir%',
                  subtitle:
                      tir == null ? 'No readings yet' : 'Based on recent logs',
                ),
                const SizedBox(width: 10),
                _InsightTile(
                  icon: Icons.emoji_events,
                  iconBg: const Color(0xFFFFF4DC),
                  iconColor: const Color(0xFFE5A91A),
                  title: hasTarget
                      ? '${summary.consumedCalories.round()} / ${summary.targets.targetCalories.round()} kcal'
                      : 'Set weight target',
                  subtitle:
                      hasTarget ? 'Daily calorie goal' : 'To calculate kcal',
                ),
                const SizedBox(width: 10),
                _InsightTile(
                  icon: Icons.eco,
                  iconBg: const Color(0xFFE6F7EA),
                  iconColor: const Color(0xFF28A745),
                  title: weightDelta == null
                      ? 'Track weight'
                      : '$weightDelta kg to goal',
                  subtitle: summary.weightKg != null
                      ? '${summary.weightKg!.toStringAsFixed(1)} kg current'
                      : 'Tap Track Weight',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InsightTile extends StatelessWidget {
  const _InsightTile({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Theme.of(context)
            .colorScheme
            .surfaceContainerHighest
            .withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 18, color: iconColor),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 11,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Upcoming appointments / sessions card.
class PatientUpcomingCard extends StatelessWidget {
  /// Creates a [PatientUpcomingCard].
  const PatientUpcomingCard({super.key, required this.onSeeAll});

  final VoidCallback onSeeAll;

  @override
  Widget build(BuildContext context) {
    final splashTheme = GlSplashThemeExtension.of(context);
    final scheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: scheme.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.calendar_today,
                size: 16,
                color: splashTheme.buttonBackground,
              ),
              const SizedBox(width: 6),
              Text(
                'Upcoming',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: splashTheme.taglineColor,
                ),
              ),
              const Spacer(),
              InkWell(
                onTap: onSeeAll,
                child: Text(
                  'See All →',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: splashTheme.titleColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          InkWell(
            onTap: onSeeAll,
            child: Text(
              'No upcoming consultations scheduled. Tap See All to book.',
              style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant),
            ),
          ),
        ],
      ),
    );
  }
}
