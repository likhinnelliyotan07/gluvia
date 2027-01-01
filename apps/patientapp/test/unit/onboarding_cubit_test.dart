import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:glcore/glcore.dart';
import 'package:patientapp/src/features/onboarding/onboarding.dart';

class _FakeOnboardingRepository implements OnboardingRepository {
  PatientOnboardingData? submitted;
  bool shouldFailSubmit = false;
  bool shouldFailOptions = false;

  @override
  Future<bool> isOnboardingCompleted() async => false;

  @override
  Future<String> uploadAvatar({
    required Uint8List bytes,
    required String fileName,
  }) async =>
      'https://example.com/avatars/$fileName';

  @override
  Future<OnboardingOptions> getOnboardingOptions() async {
    if (shouldFailOptions) {
      throw const NetworkFailure(message: 'options unavailable');
    }
    return const OnboardingOptions(
      allergens: [
        AllergenOption(key: 'peanuts', displayName: 'Peanuts'),
        AllergenOption(key: 'milk', displayName: 'Milk'),
      ],
      conditions: [
        ConditionOption(key: 'type_2_diabetes', displayName: 'Type 2 diabetes'),
        ConditionOption(key: 'asthma', displayName: 'Asthma'),
      ],
      dietTypes: [
        DietTypeOption(
          key: 'vegetarian',
          displayName: 'Vegetarian',
          icon: 'leaf',
        ),
        DietTypeOption(
          key: 'non_vegetarian',
          displayName: 'Non-vegetarian',
          icon: 'meat',
        ),
      ],
    );
  }

  @override
  Future<void> submitOnboarding(PatientOnboardingData data) async {
    if (shouldFailSubmit) {
      throw const NetworkFailure(message: 'submission failed');
    }
    submitted = data;
  }
}

void main() {
  late _FakeOnboardingRepository repository;
  late OnboardingCubit cubit;

  setUp(() {
    repository = _FakeOnboardingRepository();
    cubit = OnboardingCubit(
      getOnboardingOptions: GetOnboardingOptions(repository),
      submitOnboarding: SubmitOnboarding(repository),
    );
  });

  tearDown(() => cubit.close());

  test('starts on the first step with initial status', () {
    expect(cubit.state.step, 0);
    expect(cubit.state.status, OnboardingStatus.initial);
    expect(cubit.state.isFirstStep, isTrue);
    expect(cubit.state.isLastStep, isFalse);
  });

  test('loadOptions populates the catalogs', () async {
    await cubit.loadOptions();
    expect(cubit.state.status, OnboardingStatus.success);
    expect(cubit.state.options.allergens, hasLength(2));
    expect(cubit.state.options.conditions, hasLength(2));
    expect(cubit.state.options.dietTypes, hasLength(2));
    expect(cubit.state.options.dietTypes.first.icon, 'leaf');
  });

  test('loadOptions maps failures to the failure status', () async {
    repository.shouldFailOptions = true;
    await cubit.loadOptions();
    expect(cubit.state.status, OnboardingStatus.failure);
    expect(cubit.state.errorMessage, 'options unavailable');
  });

  test('nextStep and previousStep stay within bounds', () {
    cubit
      ..nextStep()
      ..nextStep()
      ..nextStep();
    expect(cubit.state.step, 2);
    cubit
      ..previousStep()
      ..previousStep()
      ..previousStep();
    expect(cubit.state.step, 0);
  });

  test('toggling catalog options adds and removes entries', () async {
    await cubit.loadOptions();
    final peanuts = cubit.state.options.allergens.first;
    final milk = cubit.state.options.allergens.last;

    cubit
      ..toggleAllergen(peanuts)
      ..toggleAllergen(milk);
    expect(cubit.state.allergies, hasLength(2));

    cubit.toggleAllergen(peanuts);
    expect(cubit.state.allergies.single.allergen, 'Milk');

    final diabetes = cubit.state.options.conditions.first;
    cubit.toggleCondition(diabetes);
    expect(
        cubit.state.medicalConditions.single.conditionName, 'Type 2 diabetes');
    cubit.toggleCondition(diabetes);
    expect(cubit.state.medicalConditions, isEmpty);
  });

  test('severity and status of selected entries are updated in place',
      () async {
    await cubit.loadOptions();
    cubit
      ..toggleAllergen(cubit.state.options.allergens.first)
      ..toggleCondition(cubit.state.options.conditions.first)
      ..updateAllergySeverity(0, AllergySeverity.severe)
      ..updateConditionStatus(0, ConditionStatus.resolved);

    expect(cubit.state.allergies.single.severity, AllergySeverity.severe);
    expect(
      cubit.state.medicalConditions.single.status,
      ConditionStatus.resolved,
    );
    cubit
      ..updateAllergySeverity(5, AllergySeverity.mild)
      ..updateConditionStatus(-1, ConditionStatus.active);
    expect(cubit.state.allergies.single.severity, AllergySeverity.severe);
  });

  test('selecting a diet type stores the option key', () async {
    await cubit.loadOptions();
    cubit.selectDietType(cubit.state.options.dietTypes.first);
    expect(cubit.state.dietTypeKey, 'vegetarian');
  });

  test('submit blocks on an invalid date without calling the repository',
      () async {
    cubit.dateOfBirthChanged('not-a-date');
    await cubit.submit();
    expect(cubit.state.status, OnboardingStatus.initial);
    expect(
      cubit.state.validationIssue,
      OnboardingValidationIssue.invalidDate,
    );
    expect(repository.submitted, isNull);
  });

  test('submit parses input and passes data to the repository', () async {
    await cubit.loadOptions();
    cubit
      ..dateOfBirthChanged('1990-04-01')
      ..phoneChanged(' 555 0100 ')
      ..heightChanged('170')
      ..weightChanged('70.5')
      ..genderChanged(PatientGender.male)
      ..bloodGroupChanged('A+')
      ..toggleAllergen(cubit.state.options.allergens.first)
      ..toggleCondition(cubit.state.options.conditions.first)
      ..updateConditionStatus(0, ConditionStatus.managed)
      ..selectDietType(cubit.state.options.dietTypes.first)
      ..dietNotesChanged('  no sugar  ');

    await cubit.submit();

    expect(cubit.state.status, OnboardingStatus.success);
    expect(cubit.state.isSubmitted, isTrue);
    final data = repository.submitted!;
    expect(data.profile.dateOfBirth, DateTime(1990, 4, 1));
    expect(data.profile.phone, '555 0100');
    expect(data.profile.heightCm, 170);
    expect(data.profile.weightKg, 70.5);
    expect(data.profile.gender, PatientGender.male);
    expect(data.profile.bloodGroup, 'A+');
    expect(data.allergies.single.allergen, 'Peanuts');
    expect(
      data.medicalConditions.single.status,
      ConditionStatus.managed,
    );
    expect(data.dietPreference?.dietType, 'vegetarian');
    expect(data.dietPreference?.notes, 'no sugar');
  });

  test('submit maps repository failures to an inline error message', () async {
    await cubit.loadOptions();
    repository.shouldFailSubmit = true;
    await cubit.submit();
    expect(cubit.state.status, OnboardingStatus.success);
    expect(cubit.state.errorMessage, 'submission failed');
    expect(cubit.state.isSubmitted, isFalse);
  });
}
