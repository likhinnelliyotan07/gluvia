import 'package:flutter/material.dart';
import 'package:messaging/messaging.dart';

/// App-specific list tile composing the shared card widget.
class ChatMessageTile extends StatelessWidget {
  /// Creates the tile.
  const ChatMessageTile({super.key, required this.item, this.onTap});

  /// The entity to render.
  final ChatMessage item;

  /// Optional tap action.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: ChatMessageCard(item: item),
    );
  }
}
