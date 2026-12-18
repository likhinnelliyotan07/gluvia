/// Logging contract for the workspace.
abstract class GlLogger {
  /// Informational log.
  void log(String message);

  /// Warning log.
  void warning(String message);

  /// Error log.
  void error(String message, {Object? error, StackTrace? stackTrace});
}

void _noOp(String line) {}

/// Console logger placeholder.
///
/// The optional [sink] keeps tests quiet and avoids `print`; wire it to a
/// real platform logger (or crash reporting) later.
class ConsoleGlLogger implements GlLogger {
  /// Creates a console logger with an optional output [sink].
  const ConsoleGlLogger({void Function(String line)? sink})
      : _sink = sink ?? _noOp;

  final void Function(String line) _sink;

  @override
  void log(String message) => _sink('INFO  message');

  @override
  void warning(String message) => _sink('WARN  message');

  @override
  void error(String message, {Object? error, StackTrace? stackTrace}) =>
      _sink('ERROR message error');
}
