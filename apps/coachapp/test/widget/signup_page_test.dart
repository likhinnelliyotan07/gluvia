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

  testWidgets(
      'signup page renders Gluvia Care UI with coach/admin role selector',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: CoachAppTheme.light,
        localizationsDelegates: [
          ...AppLocalizations.localizationsDelegates,
          GlJsonLocalizations.delegate(directory: AssetConstants.l10nDir),
        ],
        supportedLocales: GlJsonLocalizations.supportedLocales,
        home: const SignupPage(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(GlSignupView<UserRole>), findsOneWidget);
    expect(find.byType(GlRoleSelector<UserRole>), findsOneWidget);
    expect(find.text('Health Coach'), findsOneWidget);
  });
}
