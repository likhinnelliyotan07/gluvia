import 'package:equatable/equatable.dart';
import 'package:glconstants/glconstants.dart';

/// Coach profile DTO shared by multiple features.
class CoachProfileModel extends Equatable {
  /// Creates a coach profile model.
  const CoachProfileModel({
    required this.id,
    required this.displayName,
    required this.specialization,
    this.certifications = const [],
  });

  /// Deserializes from JSON.
  factory CoachProfileModel.fromJson(Map<String, dynamic> json) =>
      CoachProfileModel(
        id: json['id'] as String,
        displayName: json['display_name'] as String,
        specialization:
            UserRole.fromWireName(json['role'] as String? ?? 'health_coach'),
        certifications: (json['certifications'] as List<dynamic>? ?? [])
            .map((dynamic item) => item as String)
            .toList(),
      );

  /// Unique identifier.
  final String id;

  /// Display name.
  final String displayName;

  /// Coach specialization (health/diet/fitness).
  final UserRole specialization;

  /// Certification labels.
  final List<String> certifications;

  /// Serializes to JSON.
  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'display_name': displayName,
        'role': specialization.wireName,
        'certifications': certifications,
      };

  @override
  List<Object?> get props => [id, displayName, specialization, certifications];
}
