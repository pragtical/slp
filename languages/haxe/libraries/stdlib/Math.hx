/** Floating-point functions and constants. Trigonometric functions use angles in radians. */
class Math {

  /** Represents the ratio of the circumference of a circle to its diameter, specified by the constant, π. `PI` is approximately `3.141592653589793`. */
  static var PI: Float

  /** A special `Float` constant which denotes negative infinity. */
  static var NEGATIVE_INFINITY: Float

  /** A special `Float` constant which denotes positive infinity. */
  static var POSITIVE_INFINITY: Float

  /** A special `Float` constant which denotes an invalid number. */
  static var NaN: Float

  /** Returns the absolute value of `v`. */
  static function abs(v:Float): Float

  /** Returns the smaller of values `a` and `b`. */
  static function min(a:Float, b:Float): Float

  /** Returns the greater of values `a` and `b`. */
  static function max(a:Float, b:Float): Float

  /** Returns the trigonometric sine of the specified angle `v`, in radians. */
  static function sin(v:Float): Float

  /** Returns the trigonometric cosine of the specified angle `v`, in radians. */
  static function cos(v:Float): Float

  /** Returns the trigonometric tangent of the specified angle `v`, in radians. */
  static function tan(v:Float): Float

  /** Returns the trigonometric arc of the specified angle `v`, in radians. */
  static function asin(v:Float): Float

  /** Returns the trigonometric arc cosine of the specified angle `v`, in radians. */
  static function acos(v:Float): Float

  /** Returns the trigonometric arc tangent of the specified angle `v`, in radians. */
  static function atan(v:Float): Float

  /** Returns the trigonometric arc tangent whose tangent is the quotient of two specified numbers, in radians. */
  static function atan2(y:Float, x:Float): Float

  /** Returns Euler's number, raised to the power of `v`. */
  static function exp(v:Float): Float

  /** Returns the natural logarithm of `v`. */
  static function log(v:Float): Float

  /** Returns a specified base `v` raised to the specified power `exp`. */
  static function pow(v:Float, exp:Float): Float

  /** Returns the square root of `v`. */
  static function sqrt(v:Float): Float

  /** Rounds `v` to the nearest integer value. */
  static function round(v:Float): Int

  /** Returns the largest integer value that is not greater than `v`. */
  static function floor(v:Float): Int

  /** Returns the smallest integer value that is not less than `v`. */
  static function ceil(v:Float): Int

  /** Returns a pseudo-random number which is greater than or equal to `0.0`, and less than `1.0`. */
  static function random(): Float

  /** Returns the largest integer value that is not greater than `v`, as a `Float`. */
  static function ffloor(v:Float): Float

  /** Returns the smallest integer value that is not less than `v`, as a `Float`. */
  static function fceil(v:Float): Float

  /** Rounds `v` to the nearest integer value, as a Float. */
  static function fround(v:Float): Float

  /** Tells if `f` is a finite number. */
  static function isFinite(f:Float): Bool

  /** Tells if `f` is `Math.NaN`. */
  static function isNaN(f:Float): Bool
}
