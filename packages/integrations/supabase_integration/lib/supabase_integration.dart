/// Supabase backend integration for Gluvia.
///
/// This is the only package allowed to import `supabase_flutter`;
/// feature datasources consume these abstractions instead of calling
/// Supabase directly.
library;

export 'src/config/supabase_config.dart';
export 'src/auth/secure_supabase_local_storage.dart';
export 'src/auth/supabase_auth_remote_datasource.dart';
export 'src/clients/supabase_client_provider.dart';
export 'src/tables/supabase_table_gateway.dart';
export 'src/clients/supabase_client_provider_impl.dart';
export 'src/exceptions/supabase_integration_exception.dart';
export 'src/di/supabase_di.dart';
