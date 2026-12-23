/** This class provides advanced methods on Strings. It is ideally used with `using StringTools` and then acts as an [extension](https://haxe.org/manual/lf-static-extension.html) to the `String` class. */
class StringTools {

  /** Encode an URL by using the standard format. */
  static function urlEncode(s:String): String

  /** Decode an URL using the standard format. */
  static function urlDecode(s:String): String

  /** Escapes HTML special characters of the string `s`. */
  static function htmlEscape(s:String, quotes = false): String

  /** Unescapes HTML special characters of the string `s`. */
  static function htmlUnescape(s:String): String

  /** Returns `true` if `s` contains `value` and `false` otherwise. */
  static function contains(s:String, value:String): Bool

  /** Tells if the string `s` starts with the string `start`. */
  static function startsWith(s:String, start:String): Bool

  /** Tells if the string `s` ends with the string `end`. */
  static function endsWith(s:String, end:String): Bool

  /** Tells if the character in the string `s` at position `pos` is a space. */
  static function isSpace(s:String, pos:Int): Bool

  /** Removes leading space characters of `s`. */
  static function ltrim(s:String): String

  /** Removes trailing space characters of `s`. */
  static function rtrim(s:String): String

  /** Removes leading and trailing space characters of `s`. */
  static function trim(s:String): String

  /** Concatenates `c` to `s` until `s.length` is at least `l`. */
  static function lpad(s:String, c:String, l:Int): String

  /** Appends `c` to `s` until `s.length` is at least `l`. */
  static function rpad(s:String, c:String, l:Int): String

  /** Replace all occurrences of the String `sub` in the String `s` by the String `by`. */
  static function replace(s:String, sub:String, by:String): String

  /** Returns the character code at position `index` of String `s`, or an end-of-file indicator at if `position` equals `s.length`. */
  static function fastCodeAt(s:String, index:Int): Int

  /** Returns the character code at position `index` of String `s`, or an end-of-file indicator at if `position` equals `s.length`. */
  static function unsafeCodeAt(s:String, index:Int): Int

  /** Returns an iterator of the char codes. */
  static function iterator(s:String): StringIterator

  /** Returns an iterator of the char indexes and codes. */
  static function keyValueIterator(s:String): StringKeyValueIterator

  /** Tells if `c` represents the end-of-file (EOF) character. */
  static function isEof(c:Int): Bool
}
