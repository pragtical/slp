import haxe.Timer;
/** The `Timer` class allows you to create asynchronous timers on platforms that support events. */
class Timer {

  /** Returns a timestamp, in seconds with fractions. */
  static function stamp(): Float

  /** * Returns a monotonically increasing timestamp with millisecond resolution. * * The precision and epoch of the timer is platform defined. */
  static function milliseconds(): Int64
}
