import haxe.crypto.BaseCode;

/** Allows one to encode/decode String and bytes using a power of two base dictionary. */
class BaseCode {

  /** Use `BaseCode.decode(s:String, base:String):String` in the `haxe.crypto.BaseCode` API. */
  static function decode(s:String, base:String): String

  /** Use `BaseCode.encode(s:String, base:String):String` in the `haxe.crypto.BaseCode` API. */
  static function encode(s:String, base:String): String

  /** Use `BaseCode.new(base:Bytes)` in the `haxe.crypto.BaseCode` API. */
  function new(base:Bytes): Void

  /** Use `BaseCode.decodeBytes(b:Bytes):Bytes` in the `haxe.crypto.BaseCode` API. */
  function decodeBytes(b:Bytes): Bytes

  /** Use `BaseCode.decodeString(s:String):String` in the `haxe.crypto.BaseCode` API. */
  function decodeString(s:String): String

  /** Use `BaseCode.encodeBytes(b:Bytes):Bytes` in the `haxe.crypto.BaseCode` API. */
  function encodeBytes(b:Bytes): Bytes

  /** Use `BaseCode.encodeString(s:String):String` in the `haxe.crypto.BaseCode` API. */
  function encodeString(s:String): String

}
