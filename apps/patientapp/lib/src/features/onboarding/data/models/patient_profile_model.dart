import 'package:glcore/glcore.dart';

import '../../domain/entities/patient_profile_details.dart';

/// Data model for [PatientProfileDetails].
class PatientProfileModel extends BaseModel<PatientProfileDetails> {
  /// Creates the model.
  const PatientProfileModel({
    required this.dateOfBirth,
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

  /// Wraps [details] as a model.
  factory PatientProfileModel.fromEntity(PatientProfileDetails details) =>
      PatientProfileModel(
        dateOfBirth: details.dateOfBirth,
        age: details.age,
        avatarUrl: details.avatarUrl,
        gender: details.gender,
        phone: details.phone,
        emergencyContactName: details.emergencyContactName,
        emergencyContactPhone: details.emergencyContactPhone,
        emergencyContactRelationship: details.emergencyContactRelationship,
        emergencyContactNotes: details.emergencyContactNotes,
        medicalNotes: details.medicalNotes,
        heightCm: details.heightCm,
        weightKg: details.weightKg,
        bloodGroup: details.bloodGroup,
      );

  /// Deserializes from JSON.
  factory PatientProfileModel.fromJson(Map<String, dynamic> json) =>
      PatientProfileModel(
        dateOfBirth: json['date_of_birth'] == null
            ? null
            : DateTime.parse(json['date_of_birth'] as String),
        age: (json['age'] as num?)?.toInt(),
        avatarUrl: _trimOrNull(json['avatar_url']),
        gender: PatientGender.fromWireName(
          json['gender'] as String?,
        ),
        phone: _trimOrNull(json['phone']),
        emergencyContactName: _trimOrNull(json['emergency_contact_name']),
        emergencyContactPhone: _trimOrNull(json['emergency_contact_phone']),
        emergencyContactRelationship:
            _trimOrNull(json['emergency_contact_relationship']),
        emergencyContactNotes: _trimOrNull(json['emergency_contact_notes']),
        medicalNotes: _trimOrNull(json['medical_notes']),
        heightCm: (json['height_cm'] as num?)?.toDouble(),
        weightKg: (json['weight_kg'] as num?)?.toDouble(),
        bloodGroup: _trimOrNull(json['blood_group']),
      );

  /// Date of birth.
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

  /// Medical notes.
  final String? medicalNotes;

  /// Height in centimeters.
  final double? heightCm;

  /// Weight in kilograms.
  final double? weightKg;

  /// Blood group.
  final String? bloodGroup;

  static String? _trimOrNull(Object? value) {
    if (value is! String) {
      return null;
    }
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  /// Serializes to a `patients` row (id and timestamps are set by the
  /// backend).
  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
        'date_of_birth': dateOfBirth?.toIso8601String().split('T').first,
        'age': age,
        'avatar_url': _trimOrNull(avatarUrl),
        'gender': gender?.wireName,
        'phone': _trimOrNull(phone),
        'emergency_contact_name': _trimOrNull(emergencyContactName),
        'emergency_contact_phone': _trimOrNull(emergencyContactPhone),
        'emergency_contact_relationship':
            _trimOrNull(emergencyContactRelationship),
        'emergency_contact_notes': _trimOrNull(emergencyContactNotes),
        'medical_notes': _trimOrNull(medicalNotes),
        'height_cm': heightCm,
        'weight_kg': weightKg,
        'blood_group': _trimOrNull(bloodGroup),
      };

  @override
  PatientProfileDetails toEntity() => PatientProfileDetails(
        dateOfBirth: dateOfBirth,
        age: age,
        avatarUrl: avatarUrl,
        gender: gender,
        phone: phone,
        emergencyContactName: emergencyContactName,
        emergencyContactPhone: emergencyContactPhone,
        emergencyContactRelationship: emergencyContactRelationship,
        emergencyContactNotes: emergencyContactNotes,
        medicalNotes: medicalNotes,
        heightCm: heightCm,
        weightKg: weightKg,
        bloodGroup: bloodGroup,
      );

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
