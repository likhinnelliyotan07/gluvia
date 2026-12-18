import 'package:glcore/glcore.dart';

/// Placeholder entity for the care_team feature.
///
/// TODO(care_team): replace the sample fields with production domain
/// models once the backend schema is defined.
class CareTeamMember extends BaseEntity {
  /// Creates a careTeamMember.
  const CareTeamMember({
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
