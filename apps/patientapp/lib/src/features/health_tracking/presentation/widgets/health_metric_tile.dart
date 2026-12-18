import 'package:flutter/material.dart';
import 'package:health_tracking/health_tracking.dart';

/// App-specific list tile composing the shared card widget.
class HealthMetricTile extends StatelessWidget {
  /// Creates the tile.
  const HealthMetricTile({super.key, required this.item, this.onTap});

  /// The entity to render.
  final HealthMetric item;

  /// Optional tap action.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: HealthMetricCard(item: item),
    );
  }
}
