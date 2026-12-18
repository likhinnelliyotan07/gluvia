import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';

/// Card container styled with Gluvia tokens.
class GlCard extends StatelessWidget {
  /// Creates a card.
  const GlCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(GlSpacing.lg),
    this.margin,
    this.onTap,
  });

  /// Card content.
  final Widget child;

  /// Inner padding.
  final EdgeInsetsGeometry padding;

  /// Optional outer margin.
  final EdgeInsetsGeometry? margin;

  /// Optional tap action.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final body = Container(
      decoration: GlBoxStyles.card(context),
      padding: padding,
      child: child,
    );
    final card = onTap == null
        ? body
        : InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(GlRadius.lg),
            child: body,
          );
    return Padding(
      padding: margin ?? EdgeInsets.zero,
      child: card,
    );
  }
}
