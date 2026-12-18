import 'package:glcore/glcore.dart';

/// Placeholder entity for the video_consultation feature.
///
/// TODO(video_consultation): replace the sample fields with production domain
/// models once the backend schema is defined.
class ConsultationCall extends BaseEntity {
  /// Creates a consultationCall.
  const ConsultationCall({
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
