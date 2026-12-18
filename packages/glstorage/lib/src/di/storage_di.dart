import 'package:get_it/get_it.dart';

import '../cache/cache_service.dart';
import '../local_storage/local_storage_service.dart';
import '../preferences/preferences_service.dart';
import '../secure_storage/secure_storage_service.dart';

/// Registers the storage layer services.
void registerGlStorageDependencies(GetIt getIt) {
  getIt
    ..registerLazySingleton<SecureStorageService>(
      FlutterSecureStorageSecureStorageService.new,
    )
    ..registerLazySingleton<LocalStorageService>(
      InMemoryLocalStorageService.new,
    )
    ..registerLazySingleton<CacheService>(MemoryCacheService.new)
    ..registerLazySingleton<PreferencesService>(
      InMemoryPreferencesService.new,
    );
}
