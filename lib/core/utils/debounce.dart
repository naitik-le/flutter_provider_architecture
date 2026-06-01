import 'dart:async';

/// Debouncer that delays execution until a pause in calls.
///
/// Useful for search inputs, key typings, resize handlers, etc.
class Debouncer {
  /// Constructor receiving delay duration.
  Debouncer({this.delay = const Duration(milliseconds: 500)});

  /// Delay duration.
  final Duration delay;
  Timer? _timer;

  /// Run [action] after the debounce delay.
  /// Cancels any previously scheduled action.
  void run(void Function() action) {
    _timer?.cancel();
    _timer = Timer(delay, action);
  }

  /// Cancel any pending action.
  void cancel() {
    _timer?.cancel();
    _timer = null;
  }

  /// Whether a debounced action is pending.
  bool get isActive => _timer?.isActive ?? false;

  /// Dispose and cancel any pending timers.
  void dispose() {
    cancel();
  }
}
