/** The basic String class. */
class String {

  /** The number of characters in `this` String. */
  var length: Int

  /** Creates a copy from a given String. */
  function new(string:String): Void

  /** Returns a String where all characters of `this` String are upper case. */
  function toUpperCase(): String

  /** Returns a String where all characters of `this` String are lower case. */
  function toLowerCase(): String

  /** Returns the character at position `index` of `this` String. */
  function charAt(index:Int): String

  /** Returns the character code at position `index` of `this` String. */
  function charCodeAt(index:Int): Null<Int>

  /** Returns the position of the leftmost occurrence of `str` within `this` String. */
  function indexOf(str:String, ?startIndex:Int): Int

  /** Returns the position of the rightmost occurrence of `str` within `this` String. */
  function lastIndexOf(str:String, ?startIndex:Int): Int

  /** Splits `this` String at each occurrence of `delimiter`. */
  function split(delimiter:String): Array<String>

  /** Returns `len` characters of `this` String, starting at position `pos`. */
  function substr(pos:Int, ?len:Int): String

  /** Returns the part of `this` String from `startIndex` to but not including `endIndex`. */
  function substring(startIndex:Int, ?endIndex:Int): String

  /** Returns the String itself. */
  function toString(): String

  /** Returns the String corresponding to the character code `code`. */
  static function fromCharCode(code:Int): String
}
