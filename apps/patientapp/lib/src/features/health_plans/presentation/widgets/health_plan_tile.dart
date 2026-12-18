import 'package:flutter/material.dart';
import 'package:health_plans/health_plans.dart';

/// App-specific list tile composing the shared card widget.
class HealthPlanTile extends StatelessWidget {
  /// Creates the tile.
  const HealthPlanTile({super.key, required this.item, this.onTap});

  /// The entity to render.
  final HealthPlan item;

  /// Optional tap action.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: HealthPlanCard(item: item),
    );
  }
}
