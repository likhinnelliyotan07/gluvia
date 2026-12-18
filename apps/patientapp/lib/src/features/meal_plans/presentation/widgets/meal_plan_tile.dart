import 'package:flutter/material.dart';
import 'package:meal_plans/meal_plans.dart';

/// App-specific list tile composing the shared card widget.
class MealPlanTile extends StatelessWidget {
  /// Creates the tile.
  const MealPlanTile({super.key, required this.item, this.onTap});

  /// The entity to render.
  final MealPlan item;

  /// Optional tap action.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: MealPlanCard(item: item),
    );
  }
}
