import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../../domain/entities/daily_metric.dart';
import '../view_model/health_tracking_cubit.dart';
import '../view_model/health_tracking_state.dart';

/// Water intake tracker with tappable glasses and a progress bar.
class WaterTrackingCard extends StatelessWidget {
  /// Creates the card.
  const WaterTrackingCard({super.key, required this.state});

  /// Current tracking state.
  final HealthTrackingState state;

  static const int _glassCount = 8;

  @override
  Widget build(BuildContext context) {
    final json = GlJsonLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final cubit = context.read<HealthTrackingCubit>();
    final waterMl = state.snapshot.todayValue(MetricType.waterMl) ?? 0;
    final progress =
        (waterMl / HealthTrackingState.waterGoalMl).clamp(0.0, 1.0);
    final filledGlasses = waterMl ~/ HealthTrackingState.mlPerGlass;

    return GlCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.water_drop, color: scheme.primary),
              const SizedBox(width: GlSpacing.sm),
              Expanded(
                child: Text(
                  json.translate('trackWaterTitle'),
                  style: textTheme.titleMedium,
                ),
              ),
              Text(
                '${waterMl.toStringAsFixed(0)} / '
                '${HealthTrackingState.waterGoalMl.toStringAsFixed(0)} ml',
                style: textTheme.labelMedium?.copyWith(
                  color: scheme.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: GlSpacing.md),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: scheme.surfaceContainerHighest,
            ),
          ),
          const SizedBox(height: GlSpacing.lg),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              for (var i = 1; i <= _glassCount; i++)
                _GlassButton(
                  filled: i <= filledGlasses,
                  saving: state.savingType == MetricType.waterMl,
                  onTap: () => cubit.setWaterGlasses(i),
                ),
            ],
          ),
          const SizedBox(height: GlSpacing.md),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GlOutlinedButton(
                label: '- 250 ml',
                onPressed: state.savingType == MetricType.waterMl
                    ? null
                    : () => cubit.removeWater(250),
              ),
              const SizedBox(width: GlSpacing.md),
              GlButton(
                label: '+ 250 ml',
                onPressed: state.savingType == MetricType.waterMl
                    ? null
                    : () => cubit.logWater(250),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _GlassButton extends StatelessWidget {
  const _GlassButton({
    required this.filled,
    required this.saving,
    required this.onTap,
  });

  final bool filled;
  final bool saving;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return IconButton(
      onPressed: saving ? null : onTap,
      icon: Icon(
        filled ? Icons.water_drop : Icons.water_drop_outlined,
        size: GlSizes.iconMd,
        color: filled ? scheme.primary : scheme.outlineVariant,
      ),
    );
  }
}
