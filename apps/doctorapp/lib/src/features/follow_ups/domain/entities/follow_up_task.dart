import 'package:glcore/glcore.dart';

/// Placeholder entity for the follow_ups feature.
///
/// TODO(follow_ups): replace the sample fields with production domain
/// models once the backend schema is defined.
class FollowUpTask extends BaseEntity {
  /// Creates a followUpTask.
  const FollowUpTask({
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
