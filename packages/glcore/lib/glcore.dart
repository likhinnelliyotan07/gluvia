/// Core building blocks shared by every Gluvia layer.
///
/// Provides errors, failures, a `Result` type, use case contracts,
/// common interfaces and base entity/model classes.
library;

export 'src/errors/gl_error.dart';
export 'src/failures/failure.dart';
export 'src/result/result.dart';
export 'src/usecases/usecase.dart';
export 'src/interfaces/repository.dart';
export 'src/interfaces/disposable.dart';
export 'src/base/base_entity.dart';
export 'src/base/base_model.dart';
