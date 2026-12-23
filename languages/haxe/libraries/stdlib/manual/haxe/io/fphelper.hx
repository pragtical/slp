import haxe.io.FPHelper;

/** Helper that converts between floating point and binary representation. Always works in low-endian encoding. */
class FPHelper {

  /** Returns an Int64 representing the bytes representation of the double precision IEEE float value. WARNING : for performance reason, the same Int64 value might be reused every time. Copy its low/high values before calling again. We still ensure that this is safe to use in a multithread environment */
  static function doubleToI64(v:Float): Int64

  /** Available on cs, lua, js, python, macro, neko, java, flash, php, cpp */
  static function floatToI32(f:Float): Int

  /** Available on hl */
  static function floatToI32(f:Single): Int

  /** Available on cs, lua, js, python, macro, neko, java, flash, php, cpp */
  static function i32ToFloat(i:Int): Float

  /** Available on hl */
  static function i32ToFloat(i:Int): Single

  /** Use `FPHelper.i64ToDouble(low:Int, high:Int):Float` in the `haxe.io.FPHelper` API. */
  static function i64ToDouble(low:Int, high:Int): Float

}
