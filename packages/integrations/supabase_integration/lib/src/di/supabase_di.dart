import 'package:get_it/get_it.dart';
import 'package:glstorage/glstorage.dart';

import '../clients/supabase_client_provider.dart';
import '../clients/supabase_client_provider_impl.dart';
import '../config/supabase_config.dart';

/// Registers the Supabase integration.
///
/// When [config] is incomplete the client provider stays uninitialized and
/// data sources keep returning placeholder data. When [secureStorage] is
/// provided the Supabase auth session persists in platform secure storage.
Future<void> registerSupabaseIntegration(
  GetIt getIt, {
  required SupabaseConfig config,
  SecureStorageService? secureStorage,
}) async {
  getIt
    ..registerSingleton<SupabaseConfig>(config)
    ..registerLazySingleton<SupabaseClientProvider>(
      () => SupabaseClientProviderImpl(secureStorage: secureStorage),
    );
  if (config.isConfigured) {
    await getIt<SupabaseClientProvider>().initialize(config);
  }
}
