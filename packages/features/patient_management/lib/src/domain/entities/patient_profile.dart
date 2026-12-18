import 'package:glcore/glcore.dart';

/// Placeholder entity for the patient_management feature.
///
/// TODO(patient_management): replace the sample fields with production domain
/// models once the backend schema is defined.
class PatientProfile extends BaseEntity {
  /// Creates a patientProfile.
  const PatientProfile({
    required super.id,
    required super.createdAt,
    required super.updatedAt,
    required this.title,
    this.description,
  });

  /// Sample display field.
  final String title;

  /// Sample detail field.
  final String? description;

  @override
  List<Object?> get props => [...super.props, title, description];
}
