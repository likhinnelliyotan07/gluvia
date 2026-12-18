import 'package:flutter/widgets.dart';

import 'src/app/app.dart';
import 'src/app/app_initializer.dart';

/// Entry point for Gluvia Care.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppInitializer.bootstrap();
  runApp(const GluviaCareApp());
}
