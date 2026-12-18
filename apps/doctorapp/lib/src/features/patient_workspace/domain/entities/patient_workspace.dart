import 'package:glcore/glcore.dart';

/// Placeholder entity for the patient_workspace feature.
///
/// TODO(patient_workspace): replace the sample fields with production domain
/// models once the backend schema is defined.
class PatientWorkspace extends BaseEntity {
  /// Creates a patientWorkspace.
  const PatientWorkspace({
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
