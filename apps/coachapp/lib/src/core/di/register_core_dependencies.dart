import 'package:glauth/glauth.dart';
import 'package:glconstants/glconstants.dart';
import 'package:glnetwork/glnetwork.dart';
import 'package:glstorage/glstorage.dart';
import 'package:glutils/glutils.dart';
import 'package:supabase_integration/supabase_integration.dart';

import '../../app/app_config.dart';
import '../../app/app_router.dart';
import 'injection_container.dart';

/// Registers core platform dependencies shared by every feature.
Future<void> registerCoreDependencies(AppConfig config) async {
  getIt
    ..registerSingleton<AppConfig>(config)
    ..registerLazySingleton<GlLogger>(ConsoleGlLogger.new);
  registerGlStorageDependencies(getIt);
  await registerSupabaseIntegration(
    getIt,
    config: SupabaseConfig(
      url: config.supabaseUrl,
      anonKey: config.supabaseAnonKey,
    ),
    secureStorage: getIt<SecureStorageService>(),
  );
  getIt.registerLazySingleton<NetworkInfo>(NetworkInfoImpl.new);
  registerGlAuthDependencies(
    getIt,
    remoteDatasource: SupabaseAuthRemoteDatasource(
      clientProvider: getIt<SupabaseClientProvider>(),
      defaultRole: UserRole.healthCoach,
    ),
  );
  getIt.registerLazySingleton<AppRouter>(AppRouter.new);
}
