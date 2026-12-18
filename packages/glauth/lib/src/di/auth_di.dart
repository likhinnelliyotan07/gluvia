import 'package:get_it/get_it.dart';

import '../data/datasources/auth_local_datasource.dart';
import '../data/datasources/auth_remote_datasource.dart';
import '../data/repositories/auth_repository_impl.dart';
import '../domain/repositories/auth_repository.dart';
import '../domain/services/permission_service.dart';
import '../presentation/auth_cubit.dart';

/// Registers the authentication layer for an application.
///
/// [remoteDatasource] lets an application compose a backend-backed data
/// source (e.g. the Supabase integration) while this package stays free
/// of backend dependencies; it defaults to the placeholder.
///
/// The [SessionManager] contract is intentionally not registered here
/// yet; it will be backed by the glstorage secure storage once session
/// persistence is implemented.
void registerGlAuthDependencies(
  GetIt getIt, {
  AuthRemoteDatasource? remoteDatasource,
}) {
  getIt
    ..registerLazySingleton<AuthRemoteDatasource>(
      () => remoteDatasource ?? const AuthRemoteDatasourceImpl(),
    )
    ..registerLazySingleton<AuthLocalDatasource>(
      AuthLocalDatasourceImpl.new,
    )
    ..registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(
        remote: getIt<AuthRemoteDatasource>(),
        local: getIt<AuthLocalDatasource>(),
      ),
    )
    ..registerLazySingleton<PermissionService>(RolePermissionService.new)
    ..registerLazySingleton<AuthCubit>(
      () => AuthCubit(repository: getIt<AuthRepository>()),
    );
}
