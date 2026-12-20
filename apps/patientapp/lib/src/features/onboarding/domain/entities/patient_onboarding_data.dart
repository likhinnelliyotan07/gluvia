import 'package:equatable/equatable.dart';

import 'allergy.dart';
import 'diet_preference.dart';
import 'medical_condition.dart';
import 'patient_profile_details.dart';

/// Everything a patient submits during the 3-step onboarding flow.
class PatientOnboardingData extends Equatable {
  /// Creates the onboarding data.
  const PatientOnboardingData({
    required this.profile,
    required this.allergies,
    required this.medicalConditions,
    this.dietPreference,
  });

  /// Step 1: personal details.
  final PatientProfileDetails profile;

  /// Step 2: allergies.
  final List<Allergy> allergies;

  /// Step 2: medical conditions.
  final List<MedicalCondition> medicalConditions;

  /// Step 3: diet preference.
  final DietPreference? dietPreference;

  @override
  List<Object?> get props =>
      [profile, allergies, medicalConditions, dietPreference];
}
