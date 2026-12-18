import 'package:equatable/equatable.dart';

/// Doctor profile DTO shared by multiple features.
class DoctorProfileModel extends Equatable {
  /// Creates a doctor profile model.
  const DoctorProfileModel({
    required this.id,
    required this.displayName,
    required this.specialization,
    this.licenseId,
  });

  /// Deserializes from JSON.
  factory DoctorProfileModel.fromJson(Map<String, dynamic> json) =>
      DoctorProfileModel(
        id: json['id'] as String,
        displayName: json['display_name'] as String,
        specialization: json['specialization'] as String,
        licenseId: json['license_id'] as String?,
      );

  /// Unique identifier.
  final String id;

  /// Display name.
  final String displayName;

  /// Medical specialization.
  final String specialization;

  /// Professional license identifier.
  final String? licenseId;

  /// Serializes to JSON.
  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'display_name': displayName,
        'specialization': specialization,
        'license_id': licenseId,
      };

  @override
  List<Object?> get props => [id, displayName, specialization, licenseId];
}
