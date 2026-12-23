import haxe.Int64Helper;
/** Helper for parsing to `Int64` instances. */
class Int64Helper {

  /** Create `Int64` from given string. */
  static function parseString(sParam:String): Int64

  /** Create `Int64` from given float. */
  static function fromFloat(f:Float): Int64

  /** Converts an `Int64` to a `Float`. */
  static function toFloat(x:Int64): Float
}
