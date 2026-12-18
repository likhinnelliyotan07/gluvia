import 'package:glcore/glcore.dart';

/// Placeholder entity for the settings feature.
///
/// TODO(settings): replace the sample fields with production domain
/// models once the backend schema is defined.
class UserPreferences extends BaseEntity {
  /// Creates a userPreferences.
  const UserPreferences({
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
