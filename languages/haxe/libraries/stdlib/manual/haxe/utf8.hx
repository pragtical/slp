import haxe.Utf8;

/** Since not all platforms guarantee that String always uses UTF-8 encoding, you can use this cross-platform API to perform operations on such strings. */
class Utf8 {

  /** Similar to String.charCodeAt but uses the UTF8 character position. */
  static function charCodeAt(s:String, index:Int): Int

  /** Compare two UTF8 strings, character by character. */
  static function compare(a:String, b:String): Int

  /** Decode an UTF8 string back to an ISO string. Throw an exception if a given UTF8 character is not supported by the decoder. */
  static function decode(s:String): String

  /** Encode the input ISO string into the corresponding UTF8 one. */
  static function encode(s:String): String

  /** Call the chars function for each UTF8 char of the string. */
  static function iter(s:String, chars:Int -> Void): Void

  /** Returns the number of UTF8 chars of the String. */
  static function length(s:String): Int

  /** This is similar to String.substr but the pos and len parts are considering UTF8 characters. */
  static function sub(s:String, pos:Int, len:Int): String

  /** Tells if the String is correctly encoded as UTF8. */
  static function validate(s:String): Bool

  /** Allocate a new Utf8 buffer using an optional bytes size. */
  function new(?size:Int): Void

  /** Add the given UTF8 character code to the buffer. */
  function addChar(c:Int): Void

  /** Returns the buffer converted to a String. */
  function toString(): String

}
