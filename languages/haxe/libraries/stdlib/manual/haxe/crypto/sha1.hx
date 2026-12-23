import haxe.crypto.Sha1;

/** Creates a Sha1 of a String. */
class Sha1 {

  /** Use `Sha1.encode(s:String):String` in the `haxe.crypto.Sha1` API. */
  static function encode(s:String): String

  /** Use `Sha1.make(b:Bytes):Bytes` in the `haxe.crypto.Sha1` API. */
  static function make(b:Bytes): Bytes

}
