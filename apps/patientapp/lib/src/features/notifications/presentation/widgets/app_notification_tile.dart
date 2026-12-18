import 'package:flutter/material.dart';
import 'package:notifications/notifications.dart';

/// App-specific list tile composing the shared card widget.
class AppNotificationTile extends StatelessWidget {
  /// Creates the tile.
  const AppNotificationTile({super.key, required this.item, this.onTap});

  /// The entity to render.
  final AppNotification item;

  /// Optional tap action.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: AppNotificationCard(item: item),
    );
  }
}
