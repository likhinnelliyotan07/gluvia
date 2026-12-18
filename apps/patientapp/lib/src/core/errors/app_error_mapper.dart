/// Maps thrown objects to presentable failure details.
///
/// TODO(app): localize messages and map typed error codes to ARB strings.
class AppErrorMapper {
  AppErrorMapper._();

  /// Returns a debug description for [error].
  static String message(Object error) => error.toString();
}
