import haxe.zip.Uncompress;

/** Import `haxe.zip.Uncompress` to access its members. */
class Uncompress {

  /** Use `Uncompress.run(src:Bytes, ?bufsize:Int):Bytes` in the `haxe.zip.Uncompress` API. */
  static function run(src:Bytes, ?bufsize:Int): Bytes

  /** Use `Uncompress.new(?windowBits:Int)` in the `haxe.zip.Uncompress` API. */
  function new(?windowBits:Int): Void

  /** Use `Uncompress.close():Void` in the `haxe.zip.Uncompress` API. */
  function close(): Void

  /** Use `Uncompress.execute(src:Bytes, srcPos:Int, dst:Bytes, dstPos:Int):{write:Int, read:Int, done:Bool}` in the `haxe.zip.Uncompress` API. */
  function execute(src:Bytes, srcPos:Int, dst:Bytes, dstPos:Int): {write:Int, read:Int, done:Bool}

  /** Use `Uncompress.setFlushMode(f:FlushMode):Void` in the `haxe.zip.Uncompress` API. */
  function setFlushMode(f:FlushMode): Void

}
