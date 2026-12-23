import haxe.zip.InflateImpl;

/** A pure Haxe implementation of the ZLIB Inflate algorithm which allows reading compressed data without any platform-specific support. */
class InflateImpl {

  /** Use `InflateImpl.run(i:Input, bufsize:Int = 65536):Bytes` in the `haxe.zip.InflateImpl` API. */
  static function run(i:Input, bufsize:Int = 65536): Bytes

  /** Use `InflateImpl.new(i:Input, header:Bool = true, crc:Bool = true)` in the `haxe.zip.InflateImpl` API. */
  function new(i:Input, header:Bool = true, crc:Bool = true): Void

  /** Use `InflateImpl.readBytes(b:Bytes, pos:Int, len:Int):Int` in the `haxe.zip.InflateImpl` API. */
  function readBytes(b:Bytes, pos:Int, len:Int): Int

}
