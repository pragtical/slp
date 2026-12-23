/** This abstract provides consistent cross-target unicode support for characters of any width. */
class UnicodeString {

  /** Available on cs, js, hl, java, flash, cpp */
  static var length: Int

  /** Available on cs, js, hl, java, flash, cpp */
  static function charAt(this:String, index:Int): String

  /** Available on cs, js, hl, java, flash, cpp */
  static function charCodeAt(this:String, index:Int): Null<Int>

  /** Available on cs, js, hl, java, flash, cpp */
  static function indexOf(this:String, str:String, ?startIndex:Int): Int

  /** Available on cs, lua, js, python, hl, macro, java, flash, php, cpp */
  static function iterator(this:String): StringIteratorUnicode

  /** Available on cs, lua, js, python, hl, macro, java, flash, php, cpp */
  static function keyValueIterator(this:String): StringKeyValueIteratorUnicode

  /** Available on cs, js, hl, java, flash, cpp */
  static function lastIndexOf(this:String, str:String, ?startIndex:Int): Int

  /** Available on cs, js, hl, java, flash, cpp */
  static function substr(this:String, pos:Int, ?len:Int): String

  /** Available on cs, js, hl, java, flash, cpp */
  static function substring(this:String, startIndex:Int, ?endIndex:Int): String

  /** Tells if b is a correctly encoded UTF8 byte sequence. */
  static function validate(b:Bytes, encoding:Encoding): Bool

}
