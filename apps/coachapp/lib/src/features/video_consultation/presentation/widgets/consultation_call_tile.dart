import 'package:flutter/material.dart';
import 'package:video_consultation/video_consultation.dart';

/// App-specific list tile composing the shared card widget.
class ConsultationCallTile extends StatelessWidget {
  /// Creates the tile.
  const ConsultationCallTile({super.key, required this.item, this.onTap});

  /// The entity to render.
  final ConsultationCall item;

  /// Optional tap action.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: ConsultationCallCard(item: item),
    );
  }
}
