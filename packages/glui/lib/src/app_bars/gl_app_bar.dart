import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';

/// Gluvia app bar.
class GlAppBar extends StatelessWidget implements PreferredSizeWidget {
  /// Creates an app bar.
  const GlAppBar({
    super.key,
    this.title,
    this.actions,
    this.leading,
    this.automaticallyImplyLeading = true,
    this.centerTitle,
  });

  /// Title widget (use localized text from the app).
  final Widget? title;

  /// Trailing actions.
  final List<Widget>? actions;

  /// Leading widget.
  final Widget? leading;

  /// Whether to imply the leading back button.
  final bool automaticallyImplyLeading;

  /// Whether to center the title.
  final bool? centerTitle;

  @override
  Size get preferredSize => const Size.fromHeight(GlSizes.appBarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: title,
      actions: actions,
      leading: leading,
      automaticallyImplyLeading: automaticallyImplyLeading,
      centerTitle: centerTitle,
      toolbarHeight: GlSizes.appBarHeight,
    );
  }
}
