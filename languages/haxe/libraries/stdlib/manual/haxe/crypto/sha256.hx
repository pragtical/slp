import haxe.crypto.Sha256;

/** Creates a Sha256 of a String. */
class Sha256 {

  /** Use `Sha256.encode(s:String):String` in the `haxe.crypto.Sha256` API. */
  static function encode(s:String): String

  /** Use `Sha256.make(b:Bytes):Bytes` in the `haxe.crypto.Sha256` API. */
  static function make(b:Bytes): Bytes

}
