/// Base class for use cases (single public `call` method).
abstract class UseCase<Output, Params> {
  /// Creates a use case.
  const UseCase();

  /// Executes the use case.
  Future<Output> call(Params params);
}

/// Parameter type for use cases without input.
class NoParams {
  /// Creates the empty parameter object.
  const NoParams();
}
