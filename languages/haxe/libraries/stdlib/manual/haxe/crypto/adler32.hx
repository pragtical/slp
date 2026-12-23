import haxe.crypto.Adler32;

/** Calculates the Adler32 of the given Bytes. */
class Adler32 {

  /** Use `Adler32.make(b:Bytes):Int` in the `haxe.crypto.Adler32` API. */
  static function make(b:Bytes): Int

  /** Use `Adler32.read(i:Input):Adler32` in the `haxe.crypto.Adler32` API. */
  static function read(i:Input): Adler32

  /** Use `Adler32.new()` in the `haxe.crypto.Adler32` API. */
  function new(): Void

  /** Use `Adler32.equals(a:Adler32):Bool` in the `haxe.crypto.Adler32` API. */
  function equals(a:Adler32): Bool

  /** Use `Adler32.get():Int` in the `haxe.crypto.Adler32` API. */
  function get(): Int

  /** Use `Adler32.toString():String` in the `haxe.crypto.Adler32` API. */
  function toString(): String

  /** Use `Adler32.update(b:Bytes, pos:Int, len:Int):Void` in the `haxe.crypto.Adler32` API. */
  function update(b:Bytes, pos:Int, len:Int): Void

}
