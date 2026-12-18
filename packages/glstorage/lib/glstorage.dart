/// Storage layer for Gluvia: secure storage, local documents, cache and
/// user preferences.
///
/// Contracts plus in-memory placeholder implementations; platform backends
/// (flutter_secure_storage, shared_preferences, hive) are wired later via
/// the same interfaces.
library;

export 'src/secure_storage/secure_storage_service.dart';
export 'src/local_storage/local_storage_service.dart';
export 'src/cache/cache_service.dart';
export 'src/preferences/preferences_service.dart';
export 'src/di/storage_di.dart';
