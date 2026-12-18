import '../core/config/app_config_loader.dart';
import '../core/di/injection_config.dart';
import 'app_theme.dart';

/// Central bootstrap sequence for Gluvia Clinical.
class AppInitializer {
  AppInitializer._();

  /// Loads configuration and wires the dependency graph.
  static Future<void> bootstrap() async {
    final config = await AppConfigLoader.load();
    await configureDependencies(config: config);
    await DoctorAppTheme.load();
    // TODO(app): initialize notifications, crash reporting and any
    // platform plugins here (never inside widgets).
  }
}
