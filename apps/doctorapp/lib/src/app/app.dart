import 'package:flutter/material.dart';

import '../core/di/injection_container.dart';
import '../l10n/app_localizations.dart';
import 'app_router.dart';
import 'app_theme.dart';

/// Root widget for Gluvia Clinical.
class GluviaClinicalApp extends StatelessWidget {
  /// Creates the root widget.
  const GluviaClinicalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => AppLocalizations.of(context).appName,
      theme: DoctorAppTheme.light,
      darkTheme: DoctorAppTheme.dark,
      routerConfig: getIt<AppRouter>().router,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
    );
  }
}
