import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../../domain/entities/daily_metric.dart';
import '../view_model/health_tracking_cubit.dart';
import '../view_model/health_tracking_state.dart';

/// Activity tracker for steps and active minutes.
class ActivityTrackingCard extends StatefulWidget {
  /// Creates the card.
  const ActivityTrackingCard({super.key, required this.state});

  /// Current tracking state.
  final HealthTrackingState state;

  @override
  State<ActivityTrackingCard> createState() => _ActivityTrackingCardState();
}

class _ActivityTrackingCardState extends State<ActivityTrackingCard> {
  final _stepsController = TextEditingController();
  final _minutesController = TextEditingController();

  @override
  void dispose() {
    _stepsController.dispose();
    _minutesController.dispose();
    super.dispose();
  }

  void _save() {
    final steps = int.tryParse(_stepsController.text.trim());
    final minutes = int.tryParse(_minutesController.text.trim());
    if (steps == null && minutes == null) {
      return;
    }
    context.read<HealthTrackingCubit>().logActivity(
          minutes: minutes?.toDouble(),
          steps: steps?.toDouble(),
        );
    _stepsController.clear();
    _minutesController.clear();
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    final json = GlJsonLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final steps = widget.state.snapshot.todayValue(MetricType.steps);
    final minutes =
        widget.state.snapshot.todayValue(MetricType.activityMinutes);
    final saving = widget.state.savingType == MetricType.steps ||
        widget.state.savingType == MetricType.activityMinutes;

    return GlCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.directions_run, color: scheme.primary),
              const SizedBox(width: GlSpacing.sm),
              Expanded(
                child: Text(
                  json.translate('trackActivityTitle'),
                  style: textTheme.titleMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: GlSpacing.md),
          Row(
            children: [
              Expanded(
                child: _ActivityStat(
                  icon: Icons.directions_walk,
                  label: json.translate('trackSteps'),
                  value: steps == null
                      ? json.translate('trackNoData')
                      : steps.toStringAsFixed(0),
                ),
              ),
              const SizedBox(width: GlSpacing.md),
              Expanded(
                child: _ActivityStat(
                  icon: Icons.timer_outlined,
                  label: json.translate('trackMinutes'),
                  value: minutes == null
                      ? json.translate('trackNoData')
                      : minutes.toStringAsFixed(0),
                ),
              ),
            ],
          ),
          const SizedBox(height: GlSpacing.md),
          Row(
            children: [
              Expanded(
                child: GlTextField(
                  controller: _stepsController,
                  label: json.translate('trackLogSteps'),
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(width: GlSpacing.md),
              Expanded(
                child: GlTextField(
                  controller: _minutesController,
                  label: json.translate('trackLogMinutes'),
                  keyboardType: TextInputType.number,
                ),
              ),
            ],
          ),
          const SizedBox(height: GlSpacing.md),
          SizedBox(
            width: double.infinity,
            child: GlButton(
              label: json.translate('trackAddActivity'),
              onPressed: saving ? null : _save,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActivityStat extends StatelessWidget {
  const _ActivityStat({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(GlSpacing.md),
      decoration: BoxDecoration(
        color: scheme.secondaryContainer.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: GlSizes.iconSm, color: scheme.primary),
              const SizedBox(width: GlSpacing.xs),
              Expanded(
                child: Text(
                  label,
                  style: textTheme.labelSmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: GlSpacing.xs),
          Text(
            value,
            style: textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
              color: scheme.primary,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
