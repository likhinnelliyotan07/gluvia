/// Storage layer for Gluvia: secure storage, local documents, cache and
/// user preferences.
///
/// Secure storage is backed by `flutter_secure_storage`
/// (Keychain/Keystore); local storage, cache and preferences still use
/// in-memory placeholders to be replaced by platform backends via the
/// same interfaces.
library;

export 'src/secure_storage/secure_storage_service.dart';
export 'src/local_storage/local_storage_service.dart';
export 'src/cache/cache_service.dart';
export 'src/preferences/preferences_service.dart';
export 'src/di/storage_di.dart';
