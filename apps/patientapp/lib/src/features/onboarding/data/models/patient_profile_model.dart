import 'package:glcore/glcore.dart';

import '../../domain/entities/patient_profile_details.dart';

/// Data model for [PatientProfileDetails].
class PatientProfileModel extends BaseModel<PatientProfileDetails> {
  /// Creates the model.
  const PatientProfileModel({
    required this.dateOfBirth,
    this.gender,
    this.phone,
    this.emergencyContactName,
    this.emergencyContactPhone,
    this.heightCm,
    this.weightKg,
    this.bloodGroup,
  });

  /// Wraps [details] as a model.
  factory PatientProfileModel.fromEntity(PatientProfileDetails details) =>
      PatientProfileModel(
        dateOfBirth: details.dateOfBirth,
        gender: details.gender,
        phone: details.phone,
        emergencyContactName: details.emergencyContactName,
        emergencyContactPhone: details.emergencyContactPhone,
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
        gender: PatientGender.fromWireName(
          json['gender'] as String?,
        ),
        phone: _trimOrNull(json['phone']),
        emergencyContactName: _trimOrNull(json['emergency_contact_name']),
        emergencyContactPhone: _trimOrNull(json['emergency_contact_phone']),
        heightCm: (json['height_cm'] as num?)?.toDouble(),
        weightKg: (json['weight_kg'] as num?)?.toDouble(),
        bloodGroup: _trimOrNull(json['blood_group']),
      );

  /// Date of birth.
  final DateTime? dateOfBirth;

  /// Gender identity.
  final PatientGender? gender;

  /// Contact phone number.
  final String? phone;

  /// Emergency contact name.
  final String? emergencyContactName;

  /// Emergency contact phone number.
  final String? emergencyContactPhone;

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
        'gender': gender?.wireName,
        'phone': _trimOrNull(phone),
        'emergency_contact_name': _trimOrNull(emergencyContactName),
        'emergency_contact_phone': _trimOrNull(emergencyContactPhone),
        'height_cm': heightCm,
        'weight_kg': weightKg,
        'blood_group': _trimOrNull(bloodGroup),
      };

  @override
  PatientProfileDetails toEntity() => PatientProfileDetails(
        dateOfBirth: dateOfBirth,
        gender: gender,
        phone: phone,
        emergencyContactName: emergencyContactName,
        emergencyContactPhone: emergencyContactPhone,
        heightCm: heightCm,
        weightKg: weightKg,
        bloodGroup: bloodGroup,
      );

  @override
  List<Object?> get props => [
        dateOfBirth,
        gender,
        phone,
        emergencyContactName,
        emergencyContactPhone,
        heightCm,
        weightKg,
        bloodGroup,
      ];
}
