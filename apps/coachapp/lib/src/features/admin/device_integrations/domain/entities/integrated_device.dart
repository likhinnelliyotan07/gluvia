import 'package:glcore/glcore.dart';

/// Placeholder entity for the admin/device_integrations feature.
///
/// TODO(device_integrations): replace the sample fields with production domain
/// models once the backend schema is defined.
class IntegratedDevice extends BaseEntity {
  /// Creates a integratedDevice.
  const IntegratedDevice({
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
