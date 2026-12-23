import haxe.EventLoop;
/** Schedule callbacks and timers for execution on an event loop. Cancel unused events to allow the loop to finish. */
class EventLoop {

  /** The EventLoop our event is part of. */
  var loop: EventLoop

  /** The event priority. Events will be executed in order of priority (highest first). */
  var priority: Int

  /** Tells if an event is blocking. It means the event loop won't return from `loop()` until this event has been stopped. */
  var isBlocking: Bool

  /** This is the main thread event loop. */
  static var main: EventLoop

  /** This is the current thread event loop. For platforms that doesn't support threads it is the same as `main`. */
  static var current: EventLoop

  /** The reference thread for this loop. If set, the loop can only be run within this thread. */
  var thread: sys.thread.Thread

  /** Add a callback to be run at each loop of the event loop. */
  function add( callb : Void -> Void, priority = 0 ): Event

  /** Add a callback to be run every `delay` seconds until stopped */
  function addTimer( callb : Void -> Void, delay : Float, priority = 0 ): Event

  /** Add a function to be run once at next loop of the event loop. */
  function run( callb : Void -> Void, priority = 0 ): Event
}
