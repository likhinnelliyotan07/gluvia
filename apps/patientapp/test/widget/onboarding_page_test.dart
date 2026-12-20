import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';
import 'package:patientapp/src/app/app_config.dart';
import 'package:patientapp/src/core/di/injection_config.dart';
import 'package:patientapp/src/core/di/injection_container.dart';
import 'package:patientapp/src/features/onboarding/onboarding.dart';
import 'package:patientapp/src/l10n/app_localizations.dart';

class _FakeOnboardingRepository implements OnboardingRepository {
  @override
  Future<OnboardingOptions> getOnboardingOptions() async =>
      const OnboardingOptions(
        allergens: [
          AllergenOption(key: 'peanuts', displayName: 'Peanuts'),
          AllergenOption(key: 'milk', displayName: 'Milk'),
        ],
        conditions: [
          ConditionOption(key: 'asthma', displayName: 'Asthma'),
        ],
        dietTypes: [
          DietTypeOption(
            key: 'vegetarian',
            displayName: 'Vegetarian',
            description: 'No meat or fish',
            icon: 'leaf',
          ),
          DietTypeOption(
            key: 'non_vegetarian',
            displayName: 'Non-vegetarian',
            icon: 'meat',
          ),
        ],
      );

  @override
  Future<void> submitOnboarding(PatientOnboardingData data) async {}
}

void main() {
  setUpAll(() async {
    await getIt.reset();
    await configureDependencies(config: AppConfig.load());
    getIt.unregister<OnboardingRepository>();
    getIt.registerLazySingleton<OnboardingRepository>(
      _FakeOnboardingRepository.new,
    );
  });

  testWidgets('onboarding loads catalogs, navigates steps and selects options',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: GlTheme.light(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const OnboardingPage(),
      ),
    );
    await tester.pumpAndSettle();

    // Step 1 renders the personal details form without a back button.
    expect(find.text('Date of birth'), findsOneWidget);
    expect(find.byType(GlOutlinedButton), findsNothing);

    // Move to step 2: backend allergen and condition options render as
    // selectable chips.
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Peanuts'), findsOneWidget);
    expect(find.text('Asthma'), findsOneWidget);

    // Selecting an allergen chip marks it selected.
    await tester.tap(find.text('Peanuts'));
    await tester.pumpAndSettle();
    final chip = tester.widget<FilterChip>(
      find.widgetWithText(FilterChip, 'Peanuts'),
    );
    expect(chip.selected, isTrue);

    // Move to step 3: diet options render with their catalog data.
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Vegetarian'), findsOneWidget);
    expect(find.text('No meat or fish'), findsOneWidget);
    expect(find.byIcon(Icons.eco), findsOneWidget);
    expect(find.byIcon(Icons.kebab_dining), findsOneWidget);

    // Selecting a diet option marks it as the active preference.
    await tester.tap(find.text('Vegetarian'));
    await tester.pumpAndSettle();
    expect(
      find.descendant(
        of: find.widgetWithText(GlCard, 'Vegetarian'),
        matching: find.byIcon(Icons.check_circle),
      ),
      findsOneWidget,
    );

    // Invalid date input is kept and validated at submit time.
    await tester.tap(find.byType(GlOutlinedButton));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(GlOutlinedButton));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).at(0), 'not-a-date');
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get started'));
    await tester.pumpAndSettle();
    expect(find.text('Enter the date as YYYY-MM-DD.'), findsOneWidget);
  });
}
