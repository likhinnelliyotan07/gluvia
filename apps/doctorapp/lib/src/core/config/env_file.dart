import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Runtime `.env` file bundled as an app asset.
abstract final class EnvFile {
  static const String _fileName = '.env';

  static bool _loaded = false;

  /// Loads the bundled `.env` file; absent files are tolerated.
  static Future<void> load() async {
    if (_loaded) {
      return;
    }
    await dotenv.load(fileName: _fileName, isOptional: true);
    _loaded = true;
  }

  /// Reads a trimmed value, or null when missing or blank.
  static String? read(String key) {
    final value = dotenv.maybeGet(key)?.trim();
    if (value == null || value.isEmpty) {
      return null;
    }
    return value;
  }

  /// Test-only: injects [values] and marks the file as loaded so the
  /// bundled asset is never read.
  @visibleForTesting
  static void loadForTest(Map<String, String> values) {
    dotenv.testLoad(fileInput: '');
    dotenv.env.addAll(values);
    _loaded = true;
  }
}
