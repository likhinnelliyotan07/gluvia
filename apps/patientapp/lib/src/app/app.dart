import 'package:flutter/material.dart';

import '../core/di/injection_container.dart';
import '../l10n/app_localizations.dart';
import 'app_router.dart';
import 'app_theme.dart';

/// Root widget for Gluvia Connect.
class GluviaConnectApp extends StatelessWidget {
  /// Creates the root widget.
  const GluviaConnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => AppLocalizations.of(context).appName,
      theme: PatientAppTheme.light,
      darkTheme: PatientAppTheme.dark,
      routerConfig: getIt<AppRouter>().router,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
    );
  }
}
