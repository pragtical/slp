import haxe.Timer;

/** The Timer class allows you to create asynchronous timers on platforms that support events. */
class Timer {

  /** Invokes f after time_ms milliseconds. */
  static function delay(f:() -> Void, time_ms:Int): Timer

  /** Measures the time it takes to execute f, in seconds with fractions. */
  static function measure<T>(f:() -> T, ?pos:Null<PosInfos>): T

  /** Returns a timestamp, in seconds with fractions. */
  static function stamp(): Float

  /** Creates a new timer that will run every time_ms milliseconds. */
  function new(time_ms:Int): Void

  /** This method is invoked repeatedly on this Timer. */
  function run(): Void

  /** Stops this Timer. */
  function stop(): Void

}
