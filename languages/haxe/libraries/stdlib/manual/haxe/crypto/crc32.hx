import haxe.crypto.Crc32;

/** Calculates the Crc32 of the given Bytes. */
class Crc32 {

  /** Calculates the CRC32 of the given data bytes */
  static function make(data:Bytes): Int

  /** Use `Crc32.new()` in the `haxe.crypto.Crc32` API. */
  function new(): Void

  /** Use `Crc32.byte(b:Int):Void` in the `haxe.crypto.Crc32` API. */
  function byte(b:Int): Void

  /** Use `Crc32.get():Int` in the `haxe.crypto.Crc32` API. */
  function get(): Int

  /** Use `Crc32.update(b:Bytes, pos:Int, len:Int):Void` in the `haxe.crypto.Crc32` API. */
  function update(b:Bytes, pos:Int, len:Int): Void

}
