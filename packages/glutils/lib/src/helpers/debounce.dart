import 'dart:async';

/// Debounces calls (e.g. search-as-you-type).
class Debouncer {
  /// Creates a debouncer with the given [delay].
  Debouncer({this.delay = const Duration(milliseconds: 300)});

  /// Debounce window.
  final Duration delay;

  Timer? _timer;

  /// Schedules [action], replacing any pending call.
  void call(void Function() action) {
    _timer?.cancel();
    _timer = Timer(delay, action);
  }

  /// Cancels any pending call.
  void dispose() => _timer?.cancel();
}
