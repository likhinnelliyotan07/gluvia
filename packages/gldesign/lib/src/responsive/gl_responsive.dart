import 'package:flutter/widgets.dart';

import 'gl_breakpoints.dart';

/// Builder that switches layouts across Gluvia breakpoints.
///
/// [tablet] falls back to [mobile] and [desktop] falls back to [tablet]
/// when omitted.
class GlResponsiveBuilder extends StatelessWidget {
  /// Creates a responsive builder.
  const GlResponsiveBuilder({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
  });

  /// Builder for mobile layouts.
  final WidgetBuilder mobile;

  /// Builder for tablet layouts (defaults to [mobile]).
  final WidgetBuilder? tablet;

  /// Builder for desktop layouts (defaults to [tablet]).
  final WidgetBuilder? desktop;

  @override
  Widget build(BuildContext context) {
    final size = GlBreakpoints.sizeOf(MediaQuery.sizeOf(context).width);
    switch (size) {
      case GlResponsiveSize.mobile:
        return mobile(context);
      case GlResponsiveSize.tablet:
        return (tablet ?? mobile)(context);
      case GlResponsiveSize.desktop:
        return (desktop ?? tablet ?? mobile)(context);
    }
  }
}
