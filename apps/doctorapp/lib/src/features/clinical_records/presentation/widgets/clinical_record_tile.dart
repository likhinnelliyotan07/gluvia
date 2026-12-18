import 'package:flutter/material.dart';
import 'package:clinical_records/clinical_records.dart';

/// App-specific list tile composing the shared card widget.
class ClinicalRecordTile extends StatelessWidget {
  /// Creates the tile.
  const ClinicalRecordTile({super.key, required this.item, this.onTap});

  /// The entity to render.
  final ClinicalRecord item;

  /// Optional tap action.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: ClinicalRecordCard(item: item),
    );
  }
}
