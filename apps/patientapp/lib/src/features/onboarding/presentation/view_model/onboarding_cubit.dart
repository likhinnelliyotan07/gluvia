import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/allergy.dart';
import '../../domain/entities/diet_preference.dart';
import '../../domain/entities/medical_condition.dart';
import '../../domain/entities/onboarding_options.dart';
import '../../domain/entities/patient_onboarding_data.dart';
import '../../domain/entities/patient_profile_details.dart';
import '../../domain/usecases/get_onboarding_options.dart';
import '../../domain/usecases/submit_onboarding.dart';
import 'onboarding_state.dart';

/// View model for the 3-step patient onboarding flow.
///
/// The view pushes selections/fields here and renders state; catalog
/// loading, parsing and submission rules live here and the domain layer.
class OnboardingCubit extends Cubit<OnboardingState> {
  /// Creates the cubit.
  OnboardingCubit({
    required GetOnboardingOptions getOnboardingOptions,
    required SubmitOnboarding submitOnboarding,
    Future<String> Function({
      required Uint8List bytes,
      required String fileName,
    })? uploadAvatar,
  })  : _getOnboardingOptions = getOnboardingOptions,
        _submitOnboarding = submitOnboarding,
        _uploadAvatar = uploadAvatar,
        super(const OnboardingState());

  final GetOnboardingOptions _getOnboardingOptions;
  final SubmitOnboarding _submitOnboarding;
  final Future<String> Function({
    required Uint8List bytes,
    required String fileName,
  })? _uploadAvatar;

  /// Loads the allergen, condition and diet type catalogs.
  Future<void> loadOptions() async {
    emit(
      state.copyWith(
        status: OnboardingStatus.loading,
        errorMessage: null,
      ),
    );
    try {
      final options = await _getOnboardingOptions(const NoParams());
      emit(
        state.copyWith(
          status: OnboardingStatus.success,
          options: options,
        ),
      );
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: OnboardingStatus.failure,
          options: _fallbackOptions,
          errorMessage: error.message,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: OnboardingStatus.failure,
          options: _fallbackOptions,
          errorMessage: error.toString(),
        ),
      );
    }
  }

  static const OnboardingOptions _fallbackOptions = OnboardingOptions(
    allergens: [
      AllergenOption(key: 'nuts', displayName: 'Nuts'),
      AllergenOption(key: 'dairy', displayName: 'Dairy'),
      AllergenOption(key: 'pollen', displayName: 'Pollen'),
    ],
    conditions: [
      ConditionOption(key: 'diabetes', displayName: 'Diabetes'),
      ConditionOption(key: 'hypertension', displayName: 'Hypertension'),
      ConditionOption(key: 'thyroid', displayName: 'Thyroid'),
      ConditionOption(key: 'heart_disease', displayName: 'Heart Disease'),
      ConditionOption(key: 'others', displayName: 'Others'),
    ],
    dietTypes: [
      DietTypeOption(
        key: 'vegetarian',
        displayName: 'Vegetarian',
        icon: 'leaf',
      ),
      DietTypeOption(
        key: 'non_vegetarian',
        displayName: 'Non-Veg',
        icon: 'meat',
      ),
      DietTypeOption(
        key: 'vegan',
        displayName: 'Vegan',
        icon: 'sprout',
      ),
      DietTypeOption(
        key: 'other',
        displayName: 'Others',
        icon: 'more',
      ),
    ],
  );

  /// Moves to the next step when possible.
  void nextStep() {
    if (state.isLastStep) {
      return;
    }
    emit(
      state.copyWith(step: state.step + 1, status: OnboardingStatus.success),
    );
  }

  /// Moves to the previous step when possible.
  void previousStep() {
    if (state.isFirstStep) {
      return;
    }
    emit(
      state.copyWith(step: state.step - 1, status: OnboardingStatus.success),
    );
  }

  /// Step 1 bindings.
  void dateOfBirthChanged(String value) =>
      emit(state.copyWith(dateOfBirthInput: value));
  void ageChanged(String value) => emit(state.copyWith(ageInput: value));
  void avatarSelected(Uint8List bytes, String fileName) =>
      emit(state.copyWith(avatarBytes: bytes, avatarFileName: fileName));
  void genderChanged(PatientGender? value) =>
      emit(state.copyWith(gender: value));
  void phoneChanged(String value) => emit(state.copyWith(phoneInput: value));
  void heightChanged(String value) => emit(state.copyWith(heightInput: value));
  void weightChanged(String value) => emit(state.copyWith(weightInput: value));
  void bloodGroupChanged(String? value) =>
      emit(state.copyWith(bloodGroup: value));

  /// Step 2 bindings: allergies text, medical notes.
  void allergiesTextChanged(String value) {
    final parsed = value
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .map((name) => Allergy(allergen: name))
        .toList();
    emit(state.copyWith(allergiesInput: value, allergies: parsed));
  }

  void medicalNotesChanged(String value) =>
      emit(state.copyWith(medicalNotesInput: value));

  /// Step 3 bindings: emergency contact.
  void emergencyContactNameChanged(String value) =>
      emit(state.copyWith(emergencyContactNameInput: value));
  void emergencyContactPhoneChanged(String value) =>
      emit(state.copyWith(emergencyContactPhoneInput: value));
  void emergencyRelationshipChanged(String? value) =>
      emit(state.copyWith(emergencyRelationshipInput: value));
  void emergencyNotesChanged(String value) =>
      emit(state.copyWith(emergencyNotesInput: value));

  /// Step 2 bindings: toggling a catalog option adds/removes the entry.
  void toggleAllergen(AllergenOption option) {
    final existing = state.allergies
        .where((allergy) => allergy.allergen == option.displayName)
        .toList();
    if (existing.isEmpty) {
      emit(
        state.copyWith(
          allergies: [
            ...state.allergies,
            Allergy(allergen: option.displayName),
          ],
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        allergies: state.allergies
            .where((allergy) => allergy.allergen != option.displayName)
            .toList(),
      ),
    );
  }

  /// Updates the severity of the allergy at [index].
  void updateAllergySeverity(int index, AllergySeverity severity) {
    if (index < 0 || index >= state.allergies.length) {
      return;
    }
    final updated = [...state.allergies];
    updated[index] = updated[index].copyWith(severity: severity);
    emit(state.copyWith(allergies: updated));
  }

  void toggleCondition(ConditionOption option) {
    final existing = state.medicalConditions
        .where((condition) => condition.conditionName == option.displayName)
        .toList();
    if (existing.isEmpty) {
      emit(
        state.copyWith(
          medicalConditions: [
            ...state.medicalConditions,
            MedicalCondition(conditionName: option.displayName),
          ],
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        medicalConditions: state.medicalConditions
            .where((condition) => condition.conditionName != option.displayName)
            .toList(),
      ),
    );
  }

  /// Updates the status of the condition at [index].
  void updateConditionStatus(int index, ConditionStatus status) {
    if (index < 0 || index >= state.medicalConditions.length) {
      return;
    }
    final updated = [...state.medicalConditions];
    updated[index] = updated[index].copyWith(status: status);
    emit(state.copyWith(medicalConditions: updated));
  }

  /// Step 3 bindings: selecting a catalog option sets the diet type key.
  void selectDietType(DietTypeOption option) =>
      emit(state.copyWith(dietTypeKey: option.key));
  void dietNotesChanged(String value) =>
      emit(state.copyWith(dietNotesInput: value));

  /// Validates the collected input and submits the onboarding data.
  Future<void> submit() async {
    final data = _parseOnboardingData();
    if (data == null) {
      return;
    }
    emit(
      state.copyWith(
        status: OnboardingStatus.submitting,
        validationIssue: null,
        errorMessage: null,
      ),
    );
    try {
      String? avatarUrl;
      final bytes = state.avatarBytes;
      final fileName = state.avatarFileName;
      if (bytes != null && fileName != null && _uploadAvatar != null) {
        avatarUrl = await _uploadAvatar(bytes: bytes, fileName: fileName);
      }
      final finalData = avatarUrl == null
          ? data
          : PatientOnboardingData(
              profile: PatientProfileDetails(
                dateOfBirth: data.profile.dateOfBirth,
                age: data.profile.age,
                avatarUrl: avatarUrl,
                gender: data.profile.gender,
                phone: data.profile.phone,
                emergencyContactName: data.profile.emergencyContactName,
                emergencyContactPhone: data.profile.emergencyContactPhone,
                emergencyContactRelationship:
                    data.profile.emergencyContactRelationship,
                emergencyContactNotes: data.profile.emergencyContactNotes,
                medicalNotes: data.profile.medicalNotes,
                heightCm: data.profile.heightCm,
                weightKg: data.profile.weightKg,
                bloodGroup: data.profile.bloodGroup,
              ),
              allergies: data.allergies,
              medicalConditions: data.medicalConditions,
              dietPreference: data.dietPreference,
            );
      await _submitOnboarding(finalData);
      emit(
        state.copyWith(
          status: OnboardingStatus.success,
          isSubmitted: true,
          errorMessage: null,
          validationIssue: null,
        ),
      );
    } on Failure catch (error) {
      // Submission failures stay inline; the loaded form is not replaced.
      emit(
        state.copyWith(
          status: OnboardingStatus.success,
          errorMessage: error.message,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: OnboardingStatus.success,
          errorMessage: error.toString(),
        ),
      );
    }
  }

  PatientOnboardingData? _parseOnboardingData() {
    final profile = _parseProfile();
    if (profile == null) {
      return null;
    }
    final dietTypeKey = state.dietTypeKey;
    return PatientOnboardingData(
      profile: profile,
      allergies: state.allergies,
      medicalConditions: state.medicalConditions,
      dietPreference: dietTypeKey == null
          ? null
          : DietPreference(
              dietType: dietTypeKey,
              notes: _trimOrNull(state.dietNotesInput),
            ),
    );
  }

  PatientProfileDetails? _parseProfile() {
    final dobInput = state.dateOfBirthInput.trim();
    final ageInput = state.ageInput.trim();
    final heightInput = state.heightInput.trim();
    final weightInput = state.weightInput.trim();

    final dob = _parseOptional(
      dobInput,
      DateTime.tryParse,
      OnboardingValidationIssue.invalidDate,
    );
    final age = _parseOptional(
      ageInput,
      int.tryParse,
      OnboardingValidationIssue.invalidAge,
    );
    final height = _parseOptional(
      heightInput,
      double.tryParse,
      OnboardingValidationIssue.invalidHeight,
    );
    final weight = _parseOptional(
      weightInput,
      double.tryParse,
      OnboardingValidationIssue.invalidWeight,
    );
    if (!dob.isValid || !age.isValid || !height.isValid || !weight.isValid) {
      return null;
    }
    return PatientProfileDetails(
      dateOfBirth: dob.value,
      age: age.value,
      gender: state.gender,
      phone: _trimOrNull(state.phoneInput),
      emergencyContactName: _trimOrNull(state.emergencyContactNameInput),
      emergencyContactPhone: _trimOrNull(state.emergencyContactPhoneInput),
      emergencyContactRelationship: state.emergencyRelationshipInput,
      emergencyContactNotes: _trimOrNull(state.emergencyNotesInput),
      medicalNotes: _trimOrNull(state.medicalNotesInput),
      heightCm: height.value,
      weightKg: weight.value,
      bloodGroup: state.bloodGroup,
    );
  }

  _Parsed<T> _parseOptional<T>(
    String input,
    T? Function(String) parser,
    OnboardingValidationIssue issue,
  ) {
    if (input.isEmpty) {
      return _Parsed<T>.valid(null);
    }
    final value = parser(input);
    if (value == null) {
      emit(
        state.copyWith(validationIssue: issue, errorMessage: null),
      );
      return _Parsed<T>.invalid();
    }
    return _Parsed<T>.valid(value);
  }

  static String? _trimOrNull(String value) {
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
}

/// Internal parse outcome holder.
class _Parsed<T> {
  const _Parsed._(this.value, this.isValid);

  factory _Parsed.valid(T? value) => _Parsed._(value, true);
  factory _Parsed.invalid() => _Parsed<T>._(null, false);

  final T? value;
  final bool isValid;
}
