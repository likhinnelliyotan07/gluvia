import '../failures/failure.dart';

/// A value that is either a success ([Ok]) or a failure ([Err]).
sealed class Result<T> {
  const Result();

  /// Whether this is a success.
  bool get isOk => this is Ok<T>;

  /// Whether this is a failure.
  bool get isErr => this is Err<T>;
}

/// Success variant of [Result].
final class Ok<T> extends Result<T> {
  /// Creates a success.
  const Ok(this.value);

  /// The success value.
  final T value;
}

/// Failure variant of [Result].
final class Err<T> extends Result<T> {
  /// Creates a failure.
  const Err(this.failure);

  /// The failure details.
  final Failure failure;
}

/// Helpers for working with [Result].
extension ResultX<T> on Result<T> {
  /// Transforms both channels into a common type.
  R fold<R>({
    required R Function(T value) ok,
    required R Function(Failure failure) err,
  }) =>
      switch (this) {
        Ok<T> success => ok(success.value),
        Err<T> failure => err(failure.failure),
      };

  /// The success value or `null`.
  T? get valueOrNull => switch (this) {
        Ok<T> success => success.value,
        Err<T>() => null,
      };
}
