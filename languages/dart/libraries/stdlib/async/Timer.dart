import 'dart:async';

/// A countdown timer that can be configured to fire once or repeatedly.
///
/// The timer counts down from the specified duration to 0. When the timer reaches 0, the timer invokes the specified callback function. Use a periodic timer to repeatedly count down the same interval.
class Timer {

  /// Creates a new timer.
  ///
  /// The `callback` function is invoked after the given `duration`.
  Timer(Duration duration, void callback());

  /// Creates a new repeating timer.
  ///
  /// The `callback` is invoked repeatedly with `duration` intervals until canceled with the cancel function.
  Timer.periodic(Duration duration, void callback( Timer timer ));

  /// Cancels the timer.
  ///
  /// Once a Timer has been canceled, the callback function will not be called by the timer. Calling cancel more than once on a Timer is allowed, and will have no further effect.
  void cancel();

  /// Returns whether the timer is still active.
  ///
  /// A non-periodic timer is active if the callback has not been executed, and the timer has not been canceled.
  bool isActive;

  /// Runs the given `callback` asynchronously as soon as possible.
  ///
  /// This function is equivalent to `new Timer(Duration.zero, callback)`.
  static void run(void callback());

  /// The number of durations preceding the most recent timer event.
  ///
  /// The value starts at zero and is incremented each time a timer event occurs, so each callback will see a larger value than the previous one.
  int tick;

}
