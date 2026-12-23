import scala.math.BigDecimal

/** Members of `scala.math.BigDecimal` from the Scala standard library. */
class BigDecimal {

  /** Constructs a `BigDecimal` using the decimal text representation of `Double` value `d`, rounding if necessary. */
  def decimal(d: Double, mc: MathContext): BigDecimal

  /** Constructs a `BigDecimal` using the decimal text representation of `Double` value `d`. */
  def decimal(d: Double): BigDecimal

  /** Constructs a `BigDecimal` using the decimal text representation of `Float` value `f`, rounding if necessary. Note that `BigDecimal.decimal(0.1f) != 0.1f` since equality agrees with the `Double` representation, and `0.1 != 0.1f`. */
  def decimal(f: Float, mc: MathContext): BigDecimal

  /** Constructs a `BigDecimal` using the decimal text representation of `Float` value `f`. Note that `BigDecimal.decimal(0.1f) != 0.1f` since equality agrees with the `Double` representation, and `0.1 != 0.1f`. */
  def decimal(f: Float): BigDecimal

  /** Constructs a `BigDecimal` from a `Long`, rounding if necessary. This is identical to `BigDecimal(l, mc)`. */
  def decimal(l: Long, mc: MathContext): BigDecimal

  /** Constructs a `BigDecimal` from a `Long`. This is identical to `BigDecimal(l)`. */
  def decimal(l: Long): BigDecimal

  /** Constructs a `BigDecimal` using a `java.math.BigDecimal`, rounding if necessary. */
  def decimal(bd: BigDec, mc: MathContext): BigDecimal

  /** Constructs a `BigDecimal` by expanding the binary fraction contained by `Double` value `d` into a decimal representation, rounding if necessary. When a `Float` is converted to a `Double`, the binary fraction is preserved, so this method also works for converted `Float`s. */
  def binary(d: Double, mc: MathContext): BigDecimal

  /** Constructs a `BigDecimal` by expanding the binary fraction contained by `Double` value `d` into a decimal representation. Note: this also works correctly on converted `Float`s. */
  def binary(d: Double): BigDecimal

  /** Constructs a `BigDecimal` from a `java.math.BigDecimal`. The precision is the default for `BigDecimal` or enough to represent the `java.math.BigDecimal` exactly, whichever is greater. */
  def exact(repr: BigDec): BigDecimal

  /** Constructs a `BigDecimal` by fully expanding the binary fraction contained by `Double` value `d`, adjusting the precision as necessary. Note: this works correctly on converted `Float`s also. */
  def exact(d: Double): BigDecimal

  /** Constructs a `BigDecimal` that exactly represents a `BigInt`. */
  def exact(bi: BigInt): BigDecimal

  /** Constructs a `BigDecimal` that exactly represents a `Long`. Note that all creation methods for `BigDecimal` that do not take a `MathContext` represent a `Long`; this is equivalent to `apply`, `valueOf`, etc.. */
  def exact(l: Long): BigDecimal

  /** Constructs a `BigDecimal` that exactly represents the number specified in a `String`. */
  def exact(s: String): BigDecimal

  /** Constructs a `BigDecimal` that exactly represents the number specified in base 10 in a character array. */
  def exact(cs: Array[Char]): BigDecimal

  /** Constructs a `BigDecimal` using the java BigDecimal static valueOf constructor. Equivalent to `BigDecimal.decimal`. */
  def valueOf(d: Double): BigDecimal

  /** Constructs a `BigDecimal` using the java BigDecimal static valueOf constructor. */
  def valueOf(x: Long): BigDecimal

  /** Constructs a `BigDecimal` whose value is equal to that of the specified `Integer` value. */
  def apply(i: Int): BigDecimal

  /** Constructs a `BigDecimal` whose value is equal to that of the specified `Integer` value, rounding if necessary. */
  def apply(i: Int, mc: MathContext): BigDecimal

  /** Constructs a `BigDecimal` whose value is equal to that of the specified long value. */
  def apply(l: Long): BigDecimal

  /** Constructs a `BigDecimal` whose value is equal to that of the specified long value, but rounded if necessary. */
  def apply(l: Long, mc: MathContext): BigDecimal

  /** Constructs a `BigDecimal` whose unscaled value is equal to that of the specified long value. */
  def apply(unscaledVal: Long, scale: Int): BigDecimal

  /** Constructs a `BigDecimal` whose unscaled value is equal to that of the specified long value, but rounded if necessary. */
  def apply(unscaledVal: Long, scale: Int, mc: MathContext): BigDecimal

  /** Constructs a `BigDecimal` whose value is equal to that of the specified double value. Equivalent to `BigDecimal.decimal`. */
  def apply(d: Double): BigDecimal

  /** Constructs a `BigDecimal` whose value is equal to that of the specified double value, but rounded if necessary. Equivalent to `BigDecimal.decimal`. */
  def apply(d: Double, mc: MathContext): BigDecimal

  /** Translates a character array representation of a `BigDecimal` into a `BigDecimal`. */
  def apply(x: Array[Char]): BigDecimal

  /** Translates a character array representation of a `BigDecimal` into a `BigDecimal`, rounding if necessary. */
  def apply(x: Array[Char], mc: MathContext): BigDecimal

  /** Translates the decimal String representation of a `BigDecimal` into a `BigDecimal`. */
  def apply(x: String): BigDecimal

  /** Translates the decimal String representation of a `BigDecimal` into a `BigDecimal`, rounding if necessary. */
  def apply(x: String, mc: MathContext): BigDecimal

  /** Constructs a `BigDecimal` whose value is equal to that of the specified `BigInt` value. */
  def apply(x: BigInt): BigDecimal

  /** Constructs a `BigDecimal` whose value is equal to that of the specified `BigInt` value, rounding if necessary. */
  def apply(x: BigInt, mc: MathContext): BigDecimal

  /** Constructs a `BigDecimal` whose unscaled value is equal to that of the specified `BigInt` value. */
  def apply(unscaledVal: BigInt, scale: Int): BigDecimal

  /** Constructs a `BigDecimal` whose unscaled value is equal to that of the specified `BigInt` value. */
  def apply(unscaledVal: BigInt, scale: Int, mc: MathContext): BigDecimal

  /** Constructs a `BigDecimal` from a `java.math.BigDecimal`. */
  def apply(bd: BigDec): BigDecimal

  /** Implicit conversion from `Int` to `BigDecimal`. */
  def int2bigDecimal(i: Int): BigDecimal

  /** Implicit conversion from `Long` to `BigDecimal`. */
  def long2bigDecimal(l: Long): BigDecimal

  /** Implicit conversion from `Double` to `BigDecimal`. */
  def double2bigDecimal(d: Double): BigDecimal

  /** Implicit conversion from `java.math.BigDecimal` to `scala.BigDecimal`. */
  def javaBigDecimal2bigDecimal(x: BigDec): BigDecimal

  /** Returns the hash code for this `BigDecimal`. Note that this does not merely use the underlying java object's `hashCode` because we compare `BigDecimal`s with `compareTo` which deems 2 == 2.00, whereas in java these are unequal with unequal `hashCode`s. These hash codes agree with `BigInt` for whole numbers up ~4934 digits (the range of IEEE 128 bit floating point). Beyond this, hash codes will disagree; this prevents the explicit representation of the `BigInt` form for `BigDecimal` values with large exponents. */
  def hashCode(): Int

  /** Compares this `BigDecimal` with the specified value for equality. Where `Float` and `Double` disagree, `BigDecimal` will agree with the `Double` value. */
  def equals(that: Any): Boolean

  /** Compares this `BigDecimal` with the specified `BigDecimal` for equality. */
  def equals(that: BigDecimal): Boolean

  /** Compares this `BigDecimal` with the specified `BigDecimal`. */
  def compare(that: BigDecimal): Int

  /** Divide to Integral value. */
  def quot(that: BigDecimal): BigDecimal

  /** Returns the minimum of this and that, or this if the two are equal */
  def min(that: BigDecimal): BigDecimal

  /** Returns the maximum of this and that, or this if the two are equal */
  def max(that: BigDecimal): BigDecimal

  /** Remainder after dividing this by that. */
  def remainder(that: BigDecimal): BigDecimal

  /** Returns a `BigDecimal` whose value is this ** n. */
  def pow(n: Int): BigDecimal

  /** Returns the absolute value of this `BigDecimal`. */
  def abs(): BigDecimal

  /** Returns the sign of this `BigDecimal`; -1 if it is less than 0, +1 if it is greater than 0, 0 if it is equal to 0. */
  def signum(): Int

  /** Returns the sign of this `BigDecimal`; -1 if it is less than 0, +1 if it is greater than 0, 0 if it is equal to 0. */
  def sign(): BigDecimal

  /** Returns the precision of this `BigDecimal`. */
  def precision(): Int

  /** Returns a `BigDecimal` rounded according to the supplied `MathContext` settings, but preserving its own `MathContext` for future operations. */
  def round(mc: MathContext): BigDecimal

  /** Returns a `BigDecimal` rounded according to its own `MathContext` */
  def rounded(): BigDecimal

  /** Returns the scale of this `BigDecimal`. */
  def scale(): Int

  /** Returns the size of an ulp, a unit in the last place, of this `BigDecimal`. */
  def ulp(): BigDecimal

  /** Returns a new `BigDecimal` based on the supplied `MathContext`, rounded as needed. */
  def apply(mc: MathContext): BigDecimal

  /** Returns a `BigDecimal` whose scale is the specified value, and whose value is numerically equal to this `BigDecimal`'s. */
  def setScale(scale: Int): BigDecimal

  /** Creates a partially constructed `NumericRange[BigDecimal]` in range `[start;end)`, where start is the target `BigDecimal`. The step must be supplied via the "by" method of the returned object in order to receive the fully constructed range. For example: {{{ val partial = BigDecimal(1.0) to 2.0 // not usable yet val range = partial by 0.01 // now a NumericRange val range2 = BigDecimal(0) to 1.0 by 0.01 // all at once of course is fine too }}} */
  def until(end: BigDecimal): Range.Partial[BigDecimal, NumericRange.Exclusive[BigDecimal]]

  /** Same as the one-argument `until`, but creates the range immediately. */
  def until(end: BigDecimal, step: BigDecimal): NumericRange.Exclusive[BigDecimal]

  /** Like `until`, but inclusive of the end value. */
  def to(end: BigDecimal): Range.Partial[BigDecimal, NumericRange.Inclusive[BigDecimal]]

  /** Converts this `BigDecimal` to a scala.BigInt. */
  def toBigInt(): BigInt

  /** Converts this `BigDecimal` to a scala.BigInt if it can be done losslessly, returning Some(BigInt) or None. */
  def toBigIntExact(): Option[BigInt]

  /** Returns the decimal `String` representation of this `BigDecimal`. */
  def toString(): String

}
