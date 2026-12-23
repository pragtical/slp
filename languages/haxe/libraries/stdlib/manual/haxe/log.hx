import haxe.Log;

/** Log primarily provides the trace() method, which is invoked upon a call to trace() in Haxe code. */
class Log {

  /** Available on flash */
  static function clear(): Void

  /** Format the output of trace before printing it. */
  static function formatOutput(v:Dynamic, infos:PosInfos): String

  /** Available on flash */
  static function setColor(rgb:Int): Void

  /** Outputs v in a platform-dependent way. */
  static function trace(v:Dynamic, ?infos:Null<PosInfos>): Void

}
