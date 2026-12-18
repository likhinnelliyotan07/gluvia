# supabase_integration

Supabase backend integration: environment-injected configuration, client lifecycle management and GetIt registration. The only package that imports supabase_flutter.

## Dependencies

- `glcore`
- `glconstants`
- `glstorage`
- `get_it`
- `supabase_flutter`

Dependency direction: this package must never depend on applications or feature packages.

Configuration is injected per environment (`.env` file or `--dart-define`); when a `SecureStorageService` is passed at registration the Supabase auth session persists in platform secure storage (Keychain/Keystore) via `SecureSupabaseLocalStorage`.

