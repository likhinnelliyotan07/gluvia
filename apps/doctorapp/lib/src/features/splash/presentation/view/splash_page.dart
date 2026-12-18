import 'package:flutter/material.dart';
import 'package:glconstants/glconstants.dart';
import 'package:glui/glui.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/app.dart';

/// Splash screen for Gluvia Clinical (CarePro).
class SplashPage extends StatelessWidget {
  /// Creates the splash page.
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GlSplashScreen(
      brandVariant: GlSplashBrandVariant.doctorStethoscope,
      illustrationAsset: AssetConstants.splashIllustration,
      onGetStarted: () => context.go(RouteConstants.loginPath),
      onLocaleSelected: GluviaClinicalApp.localeController.setLocale,
    );
  }
}
