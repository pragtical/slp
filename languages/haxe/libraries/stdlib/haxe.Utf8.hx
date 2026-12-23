import haxe.Utf8;
/** Legacy UTF-8 encoding helpers. Prefer the Unicode-aware APIs available on your target for new code. */
class Utf8 {

  /** Add the given UTF8 character code to the buffer. */
  function addChar(c:Int): Void

  /** Returns the buffer converted to a String. */
  function toString(): String

  /** Encode the input ISO string into the corresponding UTF8 one. */
  static function encode(s:String): String

  /** Decode an UTF8 string back to an ISO string. Throw an exception if a given UTF8 character is not supported by the decoder. */
  static function decode(s:String): String

  /** Similar to `String.charCodeAt` but uses the UTF8 character position. */
  static function charCodeAt(s:String, index:Int): Int

  /** Tells if the String is correctly encoded as UTF8. */
  static function validate(s:String): Bool

  /** Compare two UTF8 strings, character by character. */
  static function compare(a:String, b:String): Int

  /** This is similar to `String.substr` but the `pos` and `len` parts are considering UTF8 characters. */
  static function sub(s:String, pos:Int, len:Int): String
}
