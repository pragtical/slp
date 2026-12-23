import haxe.crypto.Base64;

/** Allows one to encode/decode String and bytes using Base64 encoding. */
class Base64 {

  /** Use `Base64.BYTES:Bytes = haxe.io.Bytes.ofString(CHARS)` in the `haxe.crypto.Base64` API. */
  static var BYTES: Bytes = haxe.io.Bytes.ofString(CHARS)

  /** Use `Base64.CHARS:String = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"` in the `haxe.crypto.Base64` API. */
  static var CHARS: String = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"

  /** Use `Base64.URL_BYTES:Bytes = haxe.io.Bytes.ofString(URL_CHARS)` in the `haxe.crypto.Base64` API. */
  static var URL_BYTES: Bytes = haxe.io.Bytes.ofString(URL_CHARS)

  /** Use `Base64.URL_CHARS:String = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_"` in the `haxe.crypto.Base64` API. */
  static var URL_CHARS: String = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_"

  /** Use `Base64.decode(str:String, complement:Bool = true):Bytes` in the `haxe.crypto.Base64` API. */
  static function decode(str:String, complement:Bool = true): Bytes

  /** Use `Base64.encode(bytes:Bytes, complement:Bool = true):String` in the `haxe.crypto.Base64` API. */
  static function encode(bytes:Bytes, complement:Bool = true): String

  /** Use `Base64.urlDecode(str:String, complement:Bool = false):Bytes` in the `haxe.crypto.Base64` API. */
  static function urlDecode(str:String, complement:Bool = false): Bytes

  /** Use `Base64.urlEncode(bytes:Bytes, complement:Bool = false):String` in the `haxe.crypto.Base64` API. */
  static function urlEncode(bytes:Bytes, complement:Bool = false): String

}
