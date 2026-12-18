import 'package:equatable/equatable.dart';

/// Base class for data models that map to entities of type [E].
abstract class BaseModel<E> extends Equatable {
  /// Creates a model.
  const BaseModel();

  /// Maps this model to its domain entity.
  E toEntity();

  /// Serializes this model to JSON.
  Map<String, dynamic> toJson();
}
