import 'package:coachapp/src/app/app_config.dart';
import 'package:coachapp/src/app/app_theme.dart';
import 'package:coachapp/src/core/di/injection_config.dart';
import 'package:coachapp/src/core/di/injection_container.dart';
import 'package:coachapp/src/features/authentication/authentication.dart';
import 'package:coachapp/src/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glconstants/glconstants.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

void main() {
  setUpAll(() async {
    await getIt.reset();
    await configureDependencies(config: AppConfig.load());
    await CoachAppTheme.load();
  });

  testWidgets('login page renders Gluvia Care UI', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: CoachAppTheme.light,
        localizationsDelegates: [
          ...AppLocalizations.localizationsDelegates,
          GlJsonLocalizations.delegate(directory: AssetConstants.l10nDir),
        ],
        supportedLocales: GlJsonLocalizations.supportedLocales,
        home: const LoginPage(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(GlLoginView), findsOneWidget);
    expect(find.byType(GlAuthTextField), findsNWidgets(2));
    expect(find.byType(GlAuthPrimaryButton), findsOneWidget);
    expect(find.text('Welcome Back!'), findsOneWidget);
    expect(find.text('Contact Us'), findsOneWidget);
  });
}
