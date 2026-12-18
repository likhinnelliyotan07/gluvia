import 'package:equatable/equatable.dart';

/// Domain-level failure value object.
class Failure extends Equatable {
  /// Creates a failure.
  const Failure({required this.message, this.code});

  /// Human-readable description (internal, not for direct UI display).
  final String message;

  /// Stable machine-readable code, when available.
  final String? code;

  @override
  List<Object?> get props => [message, code];
}

/// Network-related failure.
class NetworkFailure extends Failure {
  /// Creates a network failure.
  const NetworkFailure({required super.message, super.code});
}

/// Server-side failure.
class ServerFailure extends Failure {
  /// Creates a server failure.
  const ServerFailure({required super.message, super.code});
}

/// Local cache failure.
class CacheFailure extends Failure {
  /// Creates a cache failure.
  const CacheFailure({required super.message, super.code});
}

/// Validation failure.
class ValidationFailure extends Failure {
  /// Creates a validation failure.
  const ValidationFailure({required super.message, super.code});
}

/// Authentication/authorization failure.
class UnauthorizedFailure extends Failure {
  /// Creates an unauthorized failure.
  const UnauthorizedFailure({required super.message, super.code});
}
