import '../../app/app_config.dart';
import 'register_core_dependencies.dart';
import 'register_feature_dependencies.dart';

/// Configures the dependency graph for the application.
Future<void> configureDependencies({required AppConfig config}) async {
  await registerCoreDependencies(config);
  registerFeatureDependencies();
}
