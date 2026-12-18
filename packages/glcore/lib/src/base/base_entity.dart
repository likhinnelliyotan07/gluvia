import 'package:equatable/equatable.dart';

/// Base class for domain entities with audit fields.
abstract class BaseEntity extends Equatable {
  /// Creates an entity.
  const BaseEntity({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
  });

  /// Unique identifier.
  final String id;

  /// Creation timestamp.
  final DateTime createdAt;

  /// Last update timestamp.
  final DateTime updatedAt;

  @override
  List<Object?> get props => [id, createdAt, updatedAt];
}
