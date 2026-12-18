import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';

/// Avatar size presets.
enum GlAvatarSize { sm, md, lg }

/// Avatar showing initials or a network image.
class GlAvatar extends StatelessWidget {
  /// Creates an avatar.
  const GlAvatar({
    super.key,
    this.text,
    this.imageUrl,
    this.size = GlAvatarSize.md,
  });

  /// Initials source (e.g. display name).
  final String? text;

  /// Optional network image URL.
  final String? imageUrl;

  /// Avatar size.
  final GlAvatarSize size;

  double get _dimension => switch (size) {
        GlAvatarSize.sm => GlSizes.avatarSm,
        GlAvatarSize.md => GlSizes.avatarMd,
        GlAvatarSize.lg => GlSizes.avatarLg,
      };

  String get _initials {
    final source = (text ?? '').trim();
    if (source.isEmpty) return '?';
    final parts = source.split(RegExp(r'\s+'));
    return parts
        .take(2)
        .map((part) => part.isEmpty ? '' : part[0].toUpperCase())
        .join();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return CircleAvatar(
      radius: _dimension / 2,
      backgroundColor: scheme.primaryContainer,
      foregroundColor: scheme.onPrimaryContainer,
      backgroundImage: imageUrl == null ? null : NetworkImage(imageUrl!),
      child: imageUrl == null
          ? Text(_initials, style: Theme.of(context).textTheme.labelMedium)
          : null,
    );
  }
}
