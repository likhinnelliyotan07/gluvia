import 'package:flutter_test/flutter_test.dart';
import 'package:glconstants/glconstants.dart';
import 'package:patientapp/src/app/app_config.dart';

void main() {
  test('defaults to the dev environment without dart-defines', () {
    final config = AppConfig.load();
    expect(config.environment, AppEnvironment.dev);
    expect(config.supabaseUrl, isEmpty);
    expect(config.supabaseAnonKey, isEmpty);
  });
}
