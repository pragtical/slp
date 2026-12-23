import haxe.MainLoop.MainEvent;

/** Import `haxe.MainLoop.MainEvent` to access its members. */
class MainEvent {

  /** Tells if the event can lock the process from exiting (default:true) */
  var isBlocking: Bool = true

  /** Use `MainEvent.nextRun:Float` in the `haxe.MainLoop.MainEvent` API. */
  var nextRun: Float

  /** Use `MainEvent.priority:Int` in the `haxe.MainLoop.MainEvent` API. */
  var priority: Int

  /** Call the event. Will do nothing if the event has been stopped. */
  function call(): Void

  /** Delay the execution of the event for the given time, in seconds. If t is null, the event will be run at tick() time. */
  function delay(t:Null<Float>): Void

  /** Stop the event from firing anymore. */
  function stop(): Void

}
