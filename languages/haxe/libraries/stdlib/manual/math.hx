/** This class defines mathematical functions and constants. */
class Math {

  /** Available on cs, python, hl, macro, neko, java, flash, php, cpp */
  static var NEGATIVE_INFINITY: Float = cs.system.Double.NegativeInfinity

  /** Available on lua, js */
  static var NEGATIVE_INFINITY: Float

  /** Available on cs, python, hl, macro, neko, java, flash, php, cpp */
  static var NaN: Float = cs.system.Double.NaN

  /** Available on lua, js */
  static var NaN: Float

  /** Available on cs, js, python, hl, macro, neko, java, flash, php, cpp */
  static var PI: Float = cs.system.Math.PI

  /** Available on lua */
  static var PI: Float

  /** Available on cs, python, hl, macro, neko, java, flash, php, cpp */
  static var POSITIVE_INFINITY: Float = cs.system.Double.PositiveInfinity

  /** Available on lua, js */
  static var POSITIVE_INFINITY: Float

  /** Returns the absolute value of v. */
  static function abs(v:Float): Float

  /** Returns the trigonometric arc cosine of the specified angle v, in radians. */
  static function acos(v:Float): Float

  /** Returns the trigonometric arc of the specified angle v, in radians. */
  static function asin(v:Float): Float

  /** Returns the trigonometric arc tangent of the specified angle v, in radians. */
  static function atan(v:Float): Float

  /** Returns the trigonometric arc tangent whose tangent is the quotient of two specified numbers, in radians. */
  static function atan2(y:Float, x:Float): Float

  /** Returns the smallest integer value that is not less than v. */
  static function ceil(v:Float): Int

  /** Returns the trigonometric cosine of the specified angle v, in radians. */
  static function cos(v:Float): Float

  /** Returns Euler's number, raised to the power of v. */
  static function exp(v:Float): Float

  /** Returns the smallest integer value that is not less than v, as a Float. */
  static function fceil(v:Float): Float

  /** Returns the largest integer value that is not greater than v, as a Float. */
  static function ffloor(v:Float): Float

  /** Returns the largest integer value that is not greater than v. */
  static function floor(v:Float): Int

  /** Rounds v to the nearest integer value, as a Float. */
  static function fround(v:Float): Float

  /** Tells if f is a finite number. */
  static function isFinite(f:Float): Bool

  /** Tells if f is Math.NaN. */
  static function isNaN(f:Float): Bool

  /** Returns the natural logarithm of v. */
  static function log(v:Float): Float

  /** Returns the greater of values a and b. */
  static function max(a:Float, b:Float): Float

  /** Returns the smaller of values a and b. */
  static function min(a:Float, b:Float): Float

  /** Returns a specified base v raised to the specified power exp. */
  static function pow(v:Float, exp:Float): Float

  /** Returns a pseudo-random number which is greater than or equal to 0.0, and less than 1.0. */
  static function random(): Float

  /** Rounds v to the nearest integer value. */
  static function round(v:Float): Int

  /** Returns the trigonometric sine of the specified angle v, in radians. */
  static function sin(v:Float): Float

  /** Returns the square root of v. */
  static function sqrt(v:Float): Float

  /** Returns the trigonometric tangent of the specified angle v, in radians. */
  static function tan(v:Float): Float

}
