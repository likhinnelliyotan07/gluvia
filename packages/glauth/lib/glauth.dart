/// Shared authentication feature for Gluvia applications.
///
/// Owns the auth repository contract, session management, role-based
/// permission abstractions and the global [AuthCubit] view model.
library;

export 'src/data/datasources/auth_remote_datasource.dart';
export 'src/data/datasources/auth_local_datasource.dart';
export 'src/data/models/auth_user_model.dart';
export 'src/data/models/session_model.dart';
export 'src/data/repositories/auth_repository_impl.dart';
export 'src/domain/entities/auth_user.dart';
export 'src/domain/entities/auth_session.dart';
export 'src/domain/repositories/auth_repository.dart';
export 'src/domain/services/session_manager.dart';
export 'src/domain/services/permission_service.dart';
export 'src/domain/usecases/sign_in.dart';
export 'src/domain/usecases/sign_up.dart';
export 'src/domain/usecases/sign_out.dart';
export 'src/domain/usecases/restore_session.dart';
export 'src/domain/usecases/watch_auth_state.dart';
export 'src/presentation/auth_cubit.dart';
export 'src/presentation/auth_state.dart';
export 'src/presentation/widgets/auth_gate.dart';
export 'src/di/auth_di.dart';
