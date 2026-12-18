import 'package:glcore/glcore.dart';

/// Placeholder entity for the clinical_records feature.
///
/// TODO(clinical_records): replace the sample fields with production domain
/// models once the backend schema is defined.
class ClinicalRecord extends BaseEntity {
  /// Creates a clinicalRecord.
  const ClinicalRecord({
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
