import haxe.EntryPoint;

/** If haxe.MainLoop is kept from DCE, then we will insert an haxe.EntryPoint.run() call just at then end of main(). This class can be redefined by custom frameworks so they can handle their own main loop logic. */
class EntryPoint {

  /** Use `EntryPoint.threadCount:Int = 0` in the `haxe.EntryPoint` API. */
  static var threadCount: Int = 0

  /** Use `EntryPoint.addThread(f:() -> Void):Void` in the `haxe.EntryPoint` API. */
  static function addThread(f:() -> Void): Void

  /** Start the main loop. Depending on the platform, this can return immediately or will only return when the application exits. */
  static function run(): Void

  /** Use `EntryPoint.runInMainThread(f:() -> Void):Void` in the `haxe.EntryPoint` API. */
  static function runInMainThread(f:() -> Void): Void

  /** Use `EntryPoint.wakeup():Void` in the `haxe.EntryPoint` API. */
  static function wakeup(): Void

}
