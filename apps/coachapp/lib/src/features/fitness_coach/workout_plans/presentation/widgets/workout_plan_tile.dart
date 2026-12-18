import 'package:flutter/material.dart';
import 'package:workout_plans/workout_plans.dart';

/// App-specific list tile composing the shared card widget.
class FitnessCoachWorkoutPlanTile extends StatelessWidget {
  /// Creates the tile.
  const FitnessCoachWorkoutPlanTile(
      {super.key, required this.item, this.onTap});

  /// The entity to render.
  final WorkoutPlan item;

  /// Optional tap action.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: WorkoutPlanCard(item: item),
    );
  }
}
