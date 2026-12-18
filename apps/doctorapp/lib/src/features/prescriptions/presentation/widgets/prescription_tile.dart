import 'package:flutter/material.dart';
import 'package:prescriptions/prescriptions.dart';

/// App-specific list tile composing the shared card widget.
class PrescriptionTile extends StatelessWidget {
  /// Creates the tile.
  const PrescriptionTile({super.key, required this.item, this.onTap});

  /// The entity to render.
  final Prescription item;

  /// Optional tap action.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: PrescriptionCard(item: item),
    );
  }
}
