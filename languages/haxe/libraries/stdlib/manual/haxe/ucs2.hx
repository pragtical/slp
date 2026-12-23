import haxe.Ucs2;

/** Cross platform UCS2 string API. */
class Ucs2 {

  /** Use `Ucs2.length:Int` in the `haxe.Ucs2` API. */
  static var length: Int

  /** Returns the character at position index of this Ucs2. */
  static function charAt(this:String, index:Int): Ucs2

  /** Returns the character code at position index of this Ucs2. */
  static function charCodeAt(this:String, index:Int): Null<Int>

  /** Returns the Ucs2 corresponding to the character code code. */
  static function fromCharCode(code:Int): Ucs2

  /** Returns the position of the leftmost occurrence of str within this Ucs2. */
  static function indexOf(this:String, str:Ucs2, ?startIndex:Int): Int

  /** Returns the position of the rightmost occurrence of str within this Ucs2. */
  static function lastIndexOf(this:String, str:Ucs2, ?startIndex:Int): Int

  /** Splits this Ucs2 at each occurrence of delimiter. */
  static function split(this:String, delimiter:Ucs2): Array<Ucs2>

  /** Returns len characters of this Ucs2, starting at position pos. */
  static function substr(this:String, pos:Int, ?len:Int): Ucs2

  /** Returns the part of this Ucs2 from startIndex to endIndex. */
  static function substring(this:String, startIndex:Int, ?endIndex:Int): Ucs2

  /** Returns a Ucs2 where all characters of this Ucs2 are lower case. */
  static function toLowerCase(this:String): Ucs2

  /** Returns the native underlying String. */
  static function toNativeString(this:String): String

  /** Returns a Ucs2 where all characters of this Ucs2 are upper case. */
  static function toUpperCase(this:String): Ucs2

}
