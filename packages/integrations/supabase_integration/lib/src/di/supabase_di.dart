import 'package:get_it/get_it.dart';

import '../clients/supabase_client_provider.dart';
import '../clients/supabase_client_provider_impl.dart';
import '../config/supabase_config.dart';

/// Registers the Supabase integration.
///
/// When [config] is incomplete the client provider stays uninitialized and
/// data sources keep returning placeholder data.
Future<void> registerSupabaseIntegration(
  GetIt getIt, {
  required SupabaseConfig config,
}) async {
  getIt
    ..registerSingleton<SupabaseConfig>(config)
    ..registerLazySingleton<SupabaseClientProvider>(
      SupabaseClientProviderImpl.new,
    );
  if (config.isConfigured) {
    await getIt<SupabaseClientProvider>().initialize(config);
  }
}
