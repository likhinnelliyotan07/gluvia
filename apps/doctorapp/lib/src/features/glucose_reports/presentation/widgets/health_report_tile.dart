import 'package:flutter/material.dart';
import 'package:reports/reports.dart';

/// App-specific list tile composing the shared card widget.
class HealthReportTile extends StatelessWidget {
  /// Creates the tile.
  const HealthReportTile({super.key, required this.item, this.onTap});

  /// The entity to render.
  final HealthReport item;

  /// Optional tap action.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: HealthReportCard(item: item),
    );
  }
}
