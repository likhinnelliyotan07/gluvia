import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../../domain/entities/daily_metric.dart';
import '../view_model/health_tracking_cubit.dart';
import '../view_model/health_tracking_state.dart';

/// Weight tracker with a quick log field and 7-day trend.
class WeightTrackingCard extends StatefulWidget {
  /// Creates the card.
  const WeightTrackingCard({super.key, required this.state});

  /// Current tracking state.
  final HealthTrackingState state;

  @override
  State<WeightTrackingCard> createState() => _WeightTrackingCardState();
}

class _WeightTrackingCardState extends State<WeightTrackingCard> {
  final _weightController = TextEditingController();

  @override
  void dispose() {
    _weightController.dispose();
    super.dispose();
  }

  void _save() {
    final value = double.tryParse(_weightController.text.trim());
    if (value == null || value <= 0) {
      return;
    }
    context.read<HealthTrackingCubit>().logWeight(value);
    _weightController.clear();
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    final json = GlJsonLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final latest = widget.state.snapshot.latestValue(MetricType.weightKg);
    final today = widget.state.snapshot.todayValue(MetricType.weightKg);
    final history = widget.state.snapshot.history(MetricType.weightKg, days: 7);
    final previous =
        history.length > 1 ? history[history.length - 2].value : null;
    final delta =
        (latest != null && previous != null) ? latest - previous : null;

    return GlCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.monitor_weight, color: scheme.primary),
              const SizedBox(width: GlSpacing.sm),
              Expanded(
                child: Text(
                  json.translate('trackWeightTitle'),
                  style: textTheme.titleMedium,
                ),
              ),
              if (delta != null)
                Row(
                  children: [
                    Icon(
                      delta > 0
                          ? Icons.trending_up
                          : delta < 0
                              ? Icons.trending_down
                              : Icons.trending_flat,
                      size: GlSizes.iconSm,
                      color: delta > 0
                          ? scheme.error
                          : delta < 0
                              ? Colors.green
                              : scheme.onSurfaceVariant,
                    ),
                    Text(
                      '${delta > 0 ? '+' : ''}${delta.toStringAsFixed(1)} kg',
                      style: textTheme.labelMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
            ],
          ),
          const SizedBox(height: GlSpacing.md),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                latest == null
                    ? json.translate('trackNoData')
                    : latest.toStringAsFixed(1),
                style: textTheme.headlineMedium?.copyWith(
                  color: scheme.primary,
                  fontWeight: FontWeight.w800,
                ),
              ),
              if (latest != null) ...[
                const SizedBox(width: GlSpacing.xs),
                Text('kg', style: textTheme.bodyMedium),
              ],
              if (today != null && today != latest) ...[
                const Spacer(),
                GlBadge(
                  label: json.translate('trackToday'),
                  tone: GlBadgeTone.info,
                ),
              ],
            ],
          ),
          const SizedBox(height: GlSpacing.md),
          if (history.isNotEmpty) _WeightTrend(values: history),
          const SizedBox(height: GlSpacing.md),
          Row(
            children: [
              Expanded(
                child: GlTextField(
                  controller: _weightController,
                  label: json.translate('trackLogWeight'),
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(width: GlSpacing.md),
              GlButton(
                label: json.translate('homeSave'),
                onPressed: widget.state.savingType == MetricType.weightKg
                    ? null
                    : _save,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Tiny inline 7-day weight trend.
class _WeightTrend extends StatelessWidget {
  const _WeightTrend({required this.values});

  final List<DailyMetric> values;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final minValue = values.map((m) => m.value).reduce((a, b) => a < b ? a : b);
    final maxValue = values.map((m) => m.value).reduce((a, b) => a > b ? a : b);
    final range = (maxValue - minValue) == 0 ? 1.0 : maxValue - minValue;
    return SizedBox(
      height: 40,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (final metric in values)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                child: Container(
                  height: 10 + ((metric.value - minValue) / range) * 30,
                  decoration: BoxDecoration(
                    color: scheme.primary.withValues(alpha: 0.35),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
