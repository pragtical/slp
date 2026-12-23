import haxe.Int64;

/** A cross-platform signed 64-bit integer. Int64 instances can be created from two 32-bit words using Int64.make(). */
class Int64 {

  /** Use `Int64.high:Int32` in the `haxe.Int64` API. */
  static var high: Int32

  /** Use `Int64.low:Int32` in the `haxe.Int64` API. */
  static var low: Int32

  /** Returns the sum of a and b. */
  static function add(a:Int64, b:Int64): Int64

  /** Returns the bitwise AND of a and b. */
  static function and(a:Int64, b:Int64): Int64

  /** Compares a and b in signed mode. Returns a negative value if a < b, positive if a > b, or 0 if a == b. */
  static function compare(a:Int64, b:Int64): Int

  /** Makes a copy of this Int64. */
  static function copy(this:__Int64): Int64

  /** Returns the quotient of a divided by b. */
  static function div(a:Int64, b:Int64): Int64

  /** Performs signed integer divison of dividend by divisor. Returns { quotient : Int64, modulus : Int64 }. */
  static function divMod(dividend:Int64, divisor:Int64): {quotient:Int64, modulus:Int64}

  /** Returns true if a is equal to b. */
  static function eq(a:Int64, b:Int64): Bool

  /** Use `Int64.fromFloat(f:Float):Int64` in the `haxe.Int64` API. */
  static function fromFloat(f:Float): Int64

  /** Returns the high 32-bit word of x. */
  static function getHigh(x:Int64): Int32

  /** Returns the low 32-bit word of x. */
  static function getLow(x:Int64): Int32

  /** Use `Int64.is(val:Dynamic):Bool` in the `haxe.Int64` API. */
  static function is(val:Dynamic): Bool

  /** Returns whether the value val is of type haxe.Int64 */
  static function isInt64(val:Dynamic): Bool

  /** Returns true if x is less than zero. */
  static function isNeg(x:Int64): Bool

  /** Returns true if x is exactly zero. */
  static function isZero(x:Int64): Bool

  /** Construct an Int64 from two 32-bit words high and low. */
  static function make(high:Int32, low:Int32): Int64

  /** Returns the modulus of a divided by b. */
  static function mod(a:Int64, b:Int64): Int64

  /** Returns the product of a and b. */
  static function mul(a:Int64, b:Int64): Int64

  /** Returns the negative of x. */
  static function neg(x:Int64): Int64

  /** Returns true if a is not equal to b. */
  static function neq(a:Int64, b:Int64): Bool

  /** Returns an Int64 with the value of the Int x. x is sign-extended to fill 64 bits. */
  static function ofInt(x:Int): Int64

  /** Returns the bitwise OR of a and b. */
  static function or(a:Int64, b:Int64): Int64

  /** Use `Int64.parseString(sParam:String):Int64` in the `haxe.Int64` API. */
  static function parseString(sParam:String): Int64

  /** Returns a left-shifted by b bits. */
  static function shl(a:Int64, b:Int): Int64

  /** Returns a right-shifted by b bits in signed mode. a is sign-extended. */
  static function shr(a:Int64, b:Int): Int64

  /** Returns a minus b. */
  static function sub(a:Int64, b:Int64): Int64

  /** Returns an Int with the value of the Int64 x. Throws an exception if x cannot be represented in 32 bits. */
  static function toInt(x:Int64): Int

  /** Returns a signed decimal String representation of x. */
  static function toStr(x:Int64): String

  /** Compares a and b in unsigned mode. Returns a negative value if a < b, positive if a > b, or 0 if a == b. */
  static function ucompare(a:Int64, b:Int64): Int

  /** Returns a right-shifted by b bits in unsigned mode. a is padded with zeroes. */
  static function ushr(a:Int64, b:Int): Int64

  /** Returns the bitwise XOR of a and b. */
  static function xor(a:Int64, b:Int64): Int64

}
