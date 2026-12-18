import 'package:flutter/material.dart';
import 'package:glconstants/glconstants.dart';
import 'package:gldesign/gldesign.dart';

import '../core/di/injection_container.dart';
import '../l10n/app_localizations.dart';
import 'app_router.dart';
import 'app_theme.dart';

/// Root widget for Gluvia Connect.
class GluviaConnectApp extends StatelessWidget {
  /// Creates the root widget.
  const GluviaConnectApp({super.key});

  /// Shared locale controller for JSON multilingual support (`en`, `hi`, `ml`).
  static final GlLocaleController localeController = GlLocaleController();

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([
        PatientAppTheme.controller,
        localeController,
      ]),
      builder: (context, _) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          onGenerateTitle: (context) => AppLocalizations.of(context).appName,
          theme: PatientAppTheme.light,
          darkTheme: PatientAppTheme.dark,
          themeMode: PatientAppTheme.controller.themeMode,
          locale: localeController.locale,
          routerConfig: getIt<AppRouter>().router,
          localizationsDelegates: [
            ...AppLocalizations.localizationsDelegates,
            GlJsonLocalizations.delegate(directory: AssetConstants.l10nDir),
          ],
          supportedLocales: GlJsonLocalizations.supportedLocales,
        );
      },
    );
  }
}
