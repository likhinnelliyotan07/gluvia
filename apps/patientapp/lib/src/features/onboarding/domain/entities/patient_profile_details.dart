import 'package:equatable/equatable.dart';

/// Gender options for the patient profile.
enum PatientGender {
  /// Male.
  male('male'),

  /// Female.
  female('female'),

  /// Other.
  other('other'),

  /// Prefer not to say.
  preferNotToSay('prefer_not_to_say');

  const PatientGender(this.wireName);

  /// Stable name used on the wire / in storage.
  final String wireName;

  /// Resolves a [wireName] to a gender.
  static PatientGender? fromWireName(String? name) => name == null
      ? null
      : PatientGender.values
          .where((gender) => gender.wireName == name)
          .firstOrNull;
}

/// Patient profile details collected during onboarding.
class PatientProfileDetails extends Equatable {
  /// Creates the profile details.
  const PatientProfileDetails({
    this.dateOfBirth,
    this.age,
    this.avatarUrl,
    this.gender,
    this.phone,
    this.emergencyContactName,
    this.emergencyContactPhone,
    this.emergencyContactRelationship,
    this.emergencyContactNotes,
    this.medicalNotes,
    this.heightCm,
    this.weightKg,
    this.bloodGroup,
  });

  /// Date of birth (`yyyy-MM-dd`).
  final DateTime? dateOfBirth;

  /// Age in years.
  final int? age;

  /// Uploaded profile photo URL.
  final String? avatarUrl;

  /// Gender identity.
  final PatientGender? gender;

  /// Contact phone number.
  final String? phone;

  /// Emergency contact name.
  final String? emergencyContactName;

  /// Emergency contact phone number.
  final String? emergencyContactPhone;

  /// Emergency contact relationship.
  final String? emergencyContactRelationship;

  /// Emergency contact additional notes.
  final String? emergencyContactNotes;

  /// Additional medical notes.
  final String? medicalNotes;

  /// Height in centimeters.
  final double? heightCm;

  /// Weight in kilograms.
  final double? weightKg;

  /// Blood group (e.g. `A+`).
  final String? bloodGroup;

  @override
  List<Object?> get props => [
        dateOfBirth,
        age,
        avatarUrl,
        gender,
        phone,
        emergencyContactName,
        emergencyContactPhone,
        emergencyContactRelationship,
        emergencyContactNotes,
        medicalNotes,
        heightCm,
        weightKg,
        bloodGroup,
      ];
}
