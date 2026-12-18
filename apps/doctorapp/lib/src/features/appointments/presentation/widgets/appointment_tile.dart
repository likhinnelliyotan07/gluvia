import 'package:flutter/material.dart';
import 'package:appointments/appointments.dart';

/// App-specific list tile composing the shared card widget.
class AppointmentTile extends StatelessWidget {
  /// Creates the tile.
  const AppointmentTile({super.key, required this.item, this.onTap});

  /// The entity to render.
  final Appointment item;

  /// Optional tap action.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: AppointmentCard(item: item),
    );
  }
}
