import 'package:flutter/material.dart';
import 'package:patient_management/patient_management.dart';

/// App-specific list tile composing the shared card widget.
class FitnessCoachPatientProfileTile extends StatelessWidget {
  /// Creates the tile.
  const FitnessCoachPatientProfileTile(
      {super.key, required this.item, this.onTap});

  /// The entity to render.
  final PatientProfile item;

  /// Optional tap action.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: PatientProfileCard(item: item),
    );
  }
}
