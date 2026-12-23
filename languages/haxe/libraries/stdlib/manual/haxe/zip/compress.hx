import haxe.zip.Compress;

/** Import `haxe.zip.Compress` to access its members. */
class Compress {

  /** Use `Compress.run(s:Bytes, level:Int):Bytes` in the `haxe.zip.Compress` API. */
  static function run(s:Bytes, level:Int): Bytes

  /** Use `Compress.new(level:Int)` in the `haxe.zip.Compress` API. */
  function new(level:Int): Void

  /** Use `Compress.close():Void` in the `haxe.zip.Compress` API. */
  function close(): Void

  /** Available on cs, lua, js, python, hl, neko, java, flash, php, cpp */
  function execute(src:Bytes, srcPos:Int, dst:Bytes, dstPos:Int): {write:Int, read:Int, done:Bool}

  /** Available on macro */
  function execute(src:Bytes, srcPos:Int, dst:Bytes, dstPos:Int): {wriet:Int, read:Int, done:Bool}

  /** Use `Compress.setFlushMode(f:FlushMode):Void` in the `haxe.zip.Compress` API. */
  function setFlushMode(f:FlushMode): Void

}
