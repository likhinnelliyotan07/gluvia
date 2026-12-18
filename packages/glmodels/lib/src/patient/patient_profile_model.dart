import 'package:equatable/equatable.dart';

/// Patient profile DTO shared by multiple features.
///
/// TODO(data): extend with clinical fields once the schema is modeled in
/// `supabase/migrations`.
class PatientProfileModel extends Equatable {
  /// Creates a patient profile model.
  const PatientProfileModel({
    required this.id,
    required this.displayName,
    this.dateOfBirth,
    this.patientNumber,
  });

  /// Deserializes from JSON.
  factory PatientProfileModel.fromJson(Map<String, dynamic> json) =>
      PatientProfileModel(
        id: json['id'] as String,
        displayName: json['display_name'] as String,
        dateOfBirth: json['date_of_birth'] as String?,
        patientNumber: json['patient_number'] as String?,
      );

  /// Unique identifier.
  final String id;

  /// Display name.
  final String displayName;

  /// ISO date of birth.
  final String? dateOfBirth;

  /// Human-readable patient number.
  final String? patientNumber;

  /// Serializes to JSON.
  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'display_name': displayName,
        'date_of_birth': dateOfBirth,
        'patient_number': patientNumber,
      };

  @override
  List<Object?> get props => [id, displayName, dateOfBirth, patientNumber];
}
