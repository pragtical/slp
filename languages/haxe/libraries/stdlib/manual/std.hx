/** The Std class provides standard methods for manipulating basic types. */
class Std {

  /** Checks if object value is an instance of class or interface c. */
  static function downcast<T, S>(value:T, c:Class<S>): S

  /** Use `Std.instance<T, S>(value:T, c:Class<S>):S` in the `Std` API. */
  static function instance<T, S>(value:T, c:Class<S>): S

  /** Converts a Float to an Int, rounded towards 0. */
  static function int(x:Float): Int

  /** DEPRECATED. Use Std.isOfType(v, t) instead. */
  static function is(v:Dynamic, t:Dynamic): Bool

  /** Tells if a value v is of the type t. Returns false if v or t are null. */
  static function isOfType(v:Dynamic, t:Dynamic): Bool

  /** Converts a String to a Float. */
  static function parseFloat(x:String): Float

  /** Converts a String to an Int. */
  static function parseInt(x:String): Null<Int>

  /** Return a random integer between 0 included and x excluded. */
  static function random(x:Int): Int

  /** Converts any value to a String. */
  static function string(s:Dynamic): String

}
