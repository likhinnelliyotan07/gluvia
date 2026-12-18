import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:coachapp/src/app/app.dart';
import 'package:coachapp/src/app/app_config.dart';
import 'package:coachapp/src/app/app_theme.dart';
import 'package:coachapp/src/core/di/injection_config.dart';
import 'package:coachapp/src/core/di/injection_container.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await getIt.reset();
    await configureDependencies(config: AppConfig.load());
    await CoachAppTheme.load();
  });

  setUp(() {
    GluviaCareApp.localeController.setLocale(const Locale('en'));
  });

  testWidgets('renders TeamWell splash screen and switches languages',
      (tester) async {
    await tester.pumpWidget(const GluviaCareApp());
    await tester.pumpAndSettle();

    expect(find.text('TeamWell'), findsOneWidget);
    expect(find.text('Support. Guide. Empower.'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);

    await tester.tap(find.text('हिं'));
    await tester.pumpAndSettle();
    expect(find.text('शुरू करें'), findsOneWidget);

    await tester.tap(find.text('മല'));
    await tester.pumpAndSettle();
    expect(find.text('ആരംഭിക്കുക'), findsOneWidget);
  });
}
