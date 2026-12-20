import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';

import '../splash/gl_splash_painters.dart';

/// Shared gradient + organic-blob scaffold for login and signup screens.
class GlAuthShell extends StatelessWidget {
  /// Creates a [GlAuthShell].
  const GlAuthShell({
    super.key,
    required this.child,
  });

  /// Scrollable form content.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final dims = GlDimensions.of(context);
    final splashTheme = GlSplashThemeExtension.of(context);

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              splashTheme.backgroundTop,
              splashTheme.backgroundBottom,
            ],
          ),
        ),
        child: CustomPaint(
          painter: GlSplashBackgroundPainter(splashTheme: splashTheme),
          child: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                dims.authHorizontalPadding,
                dims.authTopPadding,
                dims.authHorizontalPadding,
                dims.authBottomPadding,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: dims.authMaxContentWidth,
                  ),
                  child: child,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
