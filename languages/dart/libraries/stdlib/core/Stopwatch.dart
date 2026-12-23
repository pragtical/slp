/// A stopwatch which measures time while it's running.
///
/// A stopwatch is either running or stopped. It measures the elapsed time that passes while the stopwatch is running.
class Stopwatch {

  /// Creates a Stopwatch in stopped state with a zero elapsed count.
  ///
  /// The following example shows how to start a Stopwatch immediately after allocation.
  Stopwatch();

  /// The elapsedTicks counter converted to a Duration.
  Duration elapsed;

  /// The elapsedTicks counter converted to microseconds.
  int elapsedMicroseconds;

  /// The elapsedTicks counter converted to milliseconds.
  int elapsedMilliseconds;

  /// The elapsed number of clock ticks since calling start while the Stopwatch is running.
  ///
  /// This is the elapsed number of clock ticks between calling start and calling stop.
  int elapsedTicks;

  /// Frequency of the elapsed counter in Hz.
  int frequency;

  /// Whether the Stopwatch is currently running.
  bool isRunning;

  /// Resets the elapsed count to zero.
  ///
  /// This method does not stop or start the Stopwatch.
  void reset();

  /// Starts the Stopwatch.
  ///
  /// The elapsed count increases monotonically. If the Stopwatch has been stopped, then calling start again restarts it without resetting the elapsed count.
  void start();

  /// Stops the Stopwatch.
  ///
  /// The elapsedTicks count stops increasing after this call. If the Stopwatch is currently not running, then calling this method has no effect.
  void stop();

}
