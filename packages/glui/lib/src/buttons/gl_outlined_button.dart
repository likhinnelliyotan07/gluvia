import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';

/// Outlined button styled with Gluvia tokens.
class GlOutlinedButton extends StatelessWidget {
  /// Creates an outlined button.
  const GlOutlinedButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.leading,
  });

  /// Button label (localized by the caller).
  final String label;

  /// Action; `null` disables the button.
  final VoidCallback? onPressed;

  /// Optional leading icon.
  final IconData? leading;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: GlButtonStyles.outlined(context),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (leading != null) ...[
            Icon(leading),
            const SizedBox(width: GlSpacing.sm),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
