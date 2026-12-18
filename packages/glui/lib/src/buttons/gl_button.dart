import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';

/// Primary filled button.
///
/// [label] must be provided by the caller (localized); Gluvia components
/// never hardcode user-facing strings.
class GlButton extends StatelessWidget {
  /// Creates a primary button.
  const GlButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.leading,
    this.trailing,
    this.isLoading = false,
  });

  /// Button label (localized by the caller).
  final String label;

  /// Action; `null` disables the button.
  final VoidCallback? onPressed;

  /// Optional leading icon.
  final IconData? leading;

  /// Optional trailing icon.
  final IconData? trailing;

  /// Shows an inline progress indicator and disables the button.
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      style: GlButtonStyles.primary(context),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isLoading)
            const SizedBox(
              width: GlSizes.iconSm,
              height: GlSizes.iconSm,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          else if (leading != null)
            Icon(leading),
          if (leading != null || isLoading) const SizedBox(width: GlSpacing.sm),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (trailing != null) ...[
            const SizedBox(width: GlSpacing.sm),
            Icon(trailing),
          ],
        ],
      ),
    );
  }
}
