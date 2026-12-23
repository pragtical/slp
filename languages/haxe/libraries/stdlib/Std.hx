/** The Std class provides standard methods for manipulating basic types. */
class Std {

  /** Tells if a value `v` is of the type `t`. Returns `false` if `v` or `t` are null. */
  static function isOfType(v:Dynamic, t:Dynamic): Bool

  /** Converts any value to a String. */
  static function string(s:Dynamic): String

  /** Converts a `Float` to an `Int`, rounded towards 0. */
  static function int(x:Float): Int

  /** Converts a `String` to an `Int`. */
  static function parseInt(x:String): Null<Int>

  /** Converts a `String` to a `Float`. */
  static function parseFloat(x:String): Float

  /** Return a random integer between 0 included and `x` excluded. */
  static function random(x:Int): Int
}
