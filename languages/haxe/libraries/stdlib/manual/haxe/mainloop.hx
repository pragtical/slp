import haxe.MainLoop;

/** Import `haxe.MainLoop` to access its members. */
class MainLoop {

  /** Use `MainLoop.threadCount:Int` in the `haxe.MainLoop` API. */
  static var threadCount: Int

  /** Add a pending event to be run into the main loop. */
  static function add(f:() -> Void, priority:Int = 0): MainEvent

  /** Use `MainLoop.addThread(f:() -> Void):Void` in the `haxe.MainLoop` API. */
  static function addThread(f:() -> Void): Void

  /** Use `MainLoop.hasEvents():Bool` in the `haxe.MainLoop` API. */
  static function hasEvents(): Bool

  /** Use `MainLoop.runInMainThread(f:() -> Void):Void` in the `haxe.MainLoop` API. */
  static function runInMainThread(f:() -> Void): Void

}
