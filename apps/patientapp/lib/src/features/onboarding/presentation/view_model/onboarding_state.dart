import 'dart:typed_data';

import 'package:equatable/equatable.dart';

import '../../domain/entities/allergy.dart';
import '../../domain/entities/medical_condition.dart';
import '../../domain/entities/onboarding_options.dart';
import '../../domain/entities/patient_profile_details.dart';

/// View status for the onboarding flow.
///
/// [loading] loads the option catalogs; [submitting] submits the collected
/// data; [failure] covers both with [OnboardingState.errorMessage] set.
enum OnboardingStatus {
  initial,
  loading,
  success,
  submitting,
  failure,
}

/// Input validation issues surfaced as typed values so the view layer
/// can localize the message.
enum OnboardingValidationIssue {
  invalidDate,
  invalidAge,
  invalidHeight,
  invalidWeight,
}

/// View state for the 3-step onboarding flow.
class OnboardingState extends Equatable {
  /// Creates the state.
  const OnboardingState({
    this.step = 0,
    this.status = OnboardingStatus.initial,
    this.validationIssue,
    this.errorMessage,
    this.options = OnboardingOptions.empty,
    this.dateOfBirthInput = '',
    this.ageInput = '',
    this.avatarBytes,
    this.avatarFileName,
    this.gender,
    this.phoneInput = '',
    this.emergencyContactNameInput = '',
    this.emergencyContactPhoneInput = '',
    this.emergencyRelationshipInput,
    this.emergencyNotesInput = '',
    this.heightInput = '',
    this.weightInput = '',
    this.bloodGroup,
    this.allergiesInput = '',
    this.allergies = const <Allergy>[],
    this.medicalConditions = const <MedicalCondition>[],
    this.medicalNotesInput = '',
    this.dietTypeKey,
    this.dietNotesInput = '',
    this.isSubmitted = false,
  });

  /// Number of steps in the flow.
  static const int stepCount = 3;

  /// Active step index (0..2).
  final int step;

  /// View status (catalog loading, submission or failure).
  final OnboardingStatus status;

  /// Typed input validation issue, when the last submit was blocked.
  final OnboardingValidationIssue? validationIssue;

  /// Failure details, when the last load or submit failed.
  final String? errorMessage;

  /// Option catalogs loaded from the backend.
  final OnboardingOptions options;

  /// Step 1: date of birth input (`yyyy-MM-dd`).
  final String dateOfBirthInput;

  /// Step 1: age input (years).
  final String ageInput;

  /// Step 1: selected profile photo bytes (in-memory preview + upload).
  final Uint8List? avatarBytes;

  /// Step 1: selected profile photo filename.
  final String? avatarFileName;

  /// Step 1: gender selection.
  final PatientGender? gender;

  /// Step 1: phone input.
  final String phoneInput;

  /// Step 3: emergency contact name input.
  final String emergencyContactNameInput;

  /// Step 3: emergency contact phone input.
  final String emergencyContactPhoneInput;

  /// Step 3: emergency contact relationship selection.
  final String? emergencyRelationshipInput;

  /// Step 3: emergency contact additional notes.
  final String emergencyNotesInput;

  /// Step 1: height input (cm).
  final String heightInput;

  /// Step 1: weight input (kg).
  final String weightInput;

  /// Step 1: blood group selection.
  final String? bloodGroup;

  /// Step 2: comma-separated allergies text input.
  final String allergiesInput;

  /// Step 2: recorded allergies.
  final List<Allergy> allergies;

  /// Step 2: recorded medical conditions.
  final List<MedicalCondition> medicalConditions;

  /// Step 2: additional medical notes.
  final String medicalNotesInput;

  /// Step 3: selected diet type (option catalog key).
  final String? dietTypeKey;

  /// Step 3: diet notes input.
  final String dietNotesInput;

  /// Whether the onboarding data was submitted successfully.
  final bool isSubmitted;

  /// Whether the first step is active.
  bool get isFirstStep => step == 0;

  /// Whether the last step is active.
  bool get isLastStep => step == stepCount - 1;

  /// Whether the catalogs finished loading successfully.
  bool get optionsLoaded =>
      status == OnboardingStatus.success ||
      status == OnboardingStatus.submitting;

  /// Returns a copy with the provided fields replaced.
  OnboardingState copyWith({
    int? step,
    OnboardingStatus? status,
    OnboardingValidationIssue? validationIssue,
    String? errorMessage,
    OnboardingOptions? options,
    String? dateOfBirthInput,
    String? ageInput,
    Uint8List? avatarBytes,
    String? avatarFileName,
    PatientGender? gender,
    String? phoneInput,
    String? emergencyContactNameInput,
    String? emergencyContactPhoneInput,
    String? emergencyRelationshipInput,
    String? emergencyNotesInput,
    String? heightInput,
    String? weightInput,
    String? bloodGroup,
    String? allergiesInput,
    List<Allergy>? allergies,
    List<MedicalCondition>? medicalConditions,
    String? medicalNotesInput,
    String? dietTypeKey,
    String? dietNotesInput,
    bool? isSubmitted,
  }) =>
      OnboardingState(
        step: step ?? this.step,
        status: status ?? this.status,
        validationIssue: validationIssue,
        errorMessage: errorMessage,
        options: options ?? this.options,
        dateOfBirthInput: dateOfBirthInput ?? this.dateOfBirthInput,
        ageInput: ageInput ?? this.ageInput,
        avatarBytes: avatarBytes ?? this.avatarBytes,
        avatarFileName: avatarFileName ?? this.avatarFileName,
        gender: gender ?? this.gender,
        phoneInput: phoneInput ?? this.phoneInput,
        emergencyContactNameInput:
            emergencyContactNameInput ?? this.emergencyContactNameInput,
        emergencyContactPhoneInput:
            emergencyContactPhoneInput ?? this.emergencyContactPhoneInput,
        emergencyRelationshipInput:
            emergencyRelationshipInput ?? this.emergencyRelationshipInput,
        emergencyNotesInput: emergencyNotesInput ?? this.emergencyNotesInput,
        heightInput: heightInput ?? this.heightInput,
        weightInput: weightInput ?? this.weightInput,
        bloodGroup: bloodGroup ?? this.bloodGroup,
        allergiesInput: allergiesInput ?? this.allergiesInput,
        allergies: allergies ?? this.allergies,
        medicalConditions: medicalConditions ?? this.medicalConditions,
        medicalNotesInput: medicalNotesInput ?? this.medicalNotesInput,
        dietTypeKey: dietTypeKey ?? this.dietTypeKey,
        dietNotesInput: dietNotesInput ?? this.dietNotesInput,
        isSubmitted: isSubmitted ?? this.isSubmitted,
      );

  @override
  List<Object?> get props => [
        step,
        status,
        validationIssue,
        errorMessage,
        options,
        dateOfBirthInput,
        ageInput,
        avatarBytes,
        avatarFileName,
        gender,
        phoneInput,
        emergencyContactNameInput,
        emergencyContactPhoneInput,
        emergencyRelationshipInput,
        emergencyNotesInput,
        heightInput,
        weightInput,
        bloodGroup,
        allergiesInput,
        allergies,
        medicalConditions,
        medicalNotesInput,
        dietTypeKey,
        dietNotesInput,
        isSubmitted,
      ];
}
