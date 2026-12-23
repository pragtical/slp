import java.math.BigDecimal;

/**
 * Immutable, arbitrary-precision signed decimal numbers.
 */
public class BigDecimal extends Number, Comparable {

  /**
   * The value 0, with a scale of 0.
   */
  public static final BigDecimal ZERO;

  /**
   * The value 1, with a scale of 0.
   */
  public static final BigDecimal ONE;

  /**
   * The value 2, with a scale of 0.
   */
  public static final BigDecimal TWO;

  /**
   * The value 10, with a scale of 0.
   */
  public static final BigDecimal TEN;

  /**
   * Translates a character array representation of a `BigDecimal` into a `BigDecimal`, accepting the same sequence of characters as the `#BigDecimal(String)` constructor, while allowing a sub-array to be specified.
   * @param in `char` array that is the source of characters.
   * @param offset first character in the array to inspect.
   * @param len number of characters to consider.
   * @throws NumberFormatException if `in` is not a valid representation of a `BigDecimal` or the defined subarray is not wholly within `in`.
   */
  public BigDecimal(char[] in, int offset, int len);

  /**
   * Translates a character array representation of a `BigDecimal` into a `BigDecimal`, accepting the same sequence of characters as the `#BigDecimal(String)` constructor, while allowing a sub-array to be specified and with rounding according to the context settings.
   * @param in `char` array that is the source of characters.
   * @param offset first character in the array to inspect.
   * @param len number of characters to consider.
   * @param mc the context to use.
   * @throws NumberFormatException if `in` is not a valid representation of a `BigDecimal` or the defined subarray is not wholly within `in`.
   */
  public BigDecimal(char[] in, int offset, int len, MathContext mc);

  /**
   * Translates a character array representation of a `BigDecimal` into a `BigDecimal`, accepting the same sequence of characters as the `#BigDecimal(String)` constructor.
   * @param in `char` array that is the source of characters.
   * @throws NumberFormatException if `in` is not a valid representation of a `BigDecimal`.
   */
  public BigDecimal(char[] in);

  /**
   * Translates a character array representation of a `BigDecimal` into a `BigDecimal`, accepting the same sequence of characters as the `#BigDecimal(String)` constructor and with rounding according to the context settings.
   * @param in `char` array that is the source of characters.
   * @param mc the context to use.
   * @throws NumberFormatException if `in` is not a valid representation of a `BigDecimal`.
   */
  public BigDecimal(char[] in, MathContext mc);

  /**
   * Translates the string representation of a `BigDecimal` into a `BigDecimal`.
   * @param val String representation of `BigDecimal`.
   * @throws NumberFormatException if `val` is not a valid representation of a `BigDecimal`.
   */
  public BigDecimal(String val);

  /**
   * Translates the string representation of a `BigDecimal` into a `BigDecimal`, accepting the same strings as the `#BigDecimal(String)` constructor, with rounding according to the context settings.
   * @param val string representation of a `BigDecimal`.
   * @param mc the context to use.
   * @throws NumberFormatException if `val` is not a valid representation of a BigDecimal.
   */
  public BigDecimal(String val, MathContext mc);

  /**
   * Translates a `double` into a `BigDecimal` which is the exact decimal representation of the `double`'s binary floating-point value.
   * @param val `double` value to be converted to `BigDecimal`.
   * @throws NumberFormatException if `val` is infinite or NaN.
   */
  public BigDecimal(double val);

  /**
   * Translates a `double` into a `BigDecimal`, with rounding according to the context settings.
   * @param val `double` value to be converted to `BigDecimal`.
   * @param mc the context to use.
   * @throws NumberFormatException if `val` is infinite or NaN.
   */
  public BigDecimal(double val, MathContext mc);

  /**
   * Translates a `BigInteger` into a `BigDecimal`.
   * @param val `BigInteger` value to be converted to `BigDecimal`.
   */
  public BigDecimal(BigInteger val);

  /**
   * Translates a `BigInteger` into a `BigDecimal` rounding according to the context settings.
   * @param val `BigInteger` value to be converted to `BigDecimal`.
   * @param mc the context to use.
   */
  public BigDecimal(BigInteger val, MathContext mc);

  /**
   * Translates a `BigInteger` unscaled value and an `int` scale into a `BigDecimal`.
   * @param unscaledVal unscaled value of the `BigDecimal`.
   * @param scale scale of the `BigDecimal`.
   */
  public BigDecimal(BigInteger unscaledVal, int scale);

  /**
   * Translates a `BigInteger` unscaled value and an `int` scale into a `BigDecimal`, with rounding according to the context settings.
   * @param unscaledVal unscaled value of the `BigDecimal`.
   * @param scale scale of the `BigDecimal`.
   * @param mc the context to use.
   */
  public BigDecimal(BigInteger unscaledVal, int scale, MathContext mc);

  /**
   * Translates an `int` into a `BigDecimal`.
   * @param val `int` value to be converted to `BigDecimal`.
   */
  public BigDecimal(int val);

  /**
   * Translates an `int` into a `BigDecimal`, with rounding according to the context settings.
   * @param val `int` value to be converted to `BigDecimal`.
   * @param mc the context to use.
   */
  public BigDecimal(int val, MathContext mc);

  /**
   * Translates a `long` into a `BigDecimal`.
   * @param val `long` value to be converted to `BigDecimal`.
   */
  public BigDecimal(long val);

  /**
   * Translates a `long` into a `BigDecimal`, with rounding according to the context settings.
   * @param val `long` value to be converted to `BigDecimal`.
   * @param mc the context to use.
   */
  public BigDecimal(long val, MathContext mc);

  /**
   * Translates a `long` unscaled value and an `int` scale into a `BigDecimal`.
   * @param unscaledVal unscaled value of the `BigDecimal`.
   * @param scale scale of the `BigDecimal`.
   * @return a `BigDecimal` whose value is `(unscaledVal × 10^(-scale))`.
   */
  public static BigDecimal valueOf(long unscaledVal, int scale);

  /**
   * Translates a `long` value into a `BigDecimal` with a scale of zero.
   * @param val value of the `BigDecimal`.
   * @return a `BigDecimal` whose value is `val`.
   */
  public static BigDecimal valueOf(long val);

  /**
   * Translates a `double` into a `BigDecimal`, using the `double`'s canonical string representation provided by the `Double#toString(double)` method.
   * @param val `double` to convert to a `BigDecimal`.
   * @return a `BigDecimal` whose value is equal to or approximately equal to the value of `val`.
   * @throws NumberFormatException if `val` is infinite or NaN.
   */
  public static BigDecimal valueOf(double val);

  /**
   * Returns a `BigDecimal` whose value is `(this + augend)`, and whose scale is `max(this.scale(), augend.scale())`.
   * @param augend value to be added to this `BigDecimal`.
   * @return `this + augend`
   */
  public BigDecimal add(BigDecimal augend);

  /**
   * Returns a `BigDecimal` whose value is `(this + augend)`, with rounding according to the context settings.
   * @param augend value to be added to this `BigDecimal`.
   * @param mc the context to use.
   * @return `this + augend`, rounded as necessary.
   */
  public BigDecimal add(BigDecimal augend, MathContext mc);

  /**
   * Returns a `BigDecimal` whose value is `(this - subtrahend)`, and whose scale is `max(this.scale(), subtrahend.scale())`.
   * @param subtrahend value to be subtracted from this `BigDecimal`.
   * @return `this - subtrahend`
   */
  public BigDecimal subtract(BigDecimal subtrahend);

  /**
   * Returns a `BigDecimal` whose value is `(this - subtrahend)`, with rounding according to the context settings.
   * @param subtrahend value to be subtracted from this `BigDecimal`.
   * @param mc the context to use.
   * @return `this - subtrahend`, rounded as necessary.
   */
  public BigDecimal subtract(BigDecimal subtrahend, MathContext mc);

  /**
   * Returns a `BigDecimal` whose value is <code>(this × multiplicand)</code>, and whose scale is `(this.scale() + multiplicand.scale())`.
   * @param multiplicand value to be multiplied by this `BigDecimal`.
   * @return `this * multiplicand`
   */
  public BigDecimal multiply(BigDecimal multiplicand);

  /**
   * Returns a `BigDecimal` whose value is <code>(this × multiplicand)</code>, with rounding according to the context settings.
   * @param multiplicand value to be multiplied by this `BigDecimal`.
   * @param mc the context to use.
   * @return `this * multiplicand`, rounded as necessary.
   */
  public BigDecimal multiply(BigDecimal multiplicand, MathContext mc);

  /**
   * Returns a `BigDecimal` whose value is `(this / divisor)`, and whose scale is as specified.
   * @param divisor value by which this `BigDecimal` is to be divided.
   * @param scale scale of the `BigDecimal` quotient to be returned.
   * @param roundingMode rounding mode to apply.
   * @return `this / divisor`
   * @throws ArithmeticException if `divisor` is zero, `roundingMode==ROUND_UNNECESSARY` and the specified scale is insufficient to represent the result of the division exactly.
   * @throws IllegalArgumentException if `roundingMode` does not represent a valid rounding mode.
   */
  public BigDecimal divide(BigDecimal divisor, int scale, int roundingMode);

  /**
   * Returns a `BigDecimal` whose value is `(this / divisor)`, and whose scale is as specified.
   * @param divisor value by which this `BigDecimal` is to be divided.
   * @param scale scale of the `BigDecimal` quotient to be returned.
   * @param roundingMode rounding mode to apply.
   * @return `this / divisor`
   * @throws ArithmeticException if `divisor` is zero, `roundingMode==RoundingMode.UNNECESSARY` and the specified scale is insufficient to represent the result of the division exactly.
   */
  public BigDecimal divide(BigDecimal divisor, int scale, RoundingMode roundingMode);

  /**
   * Returns a `BigDecimal` whose value is `(this / divisor)`, and whose scale is `this.scale()`.
   * @param divisor value by which this `BigDecimal` is to be divided.
   * @param roundingMode rounding mode to apply.
   * @return `this / divisor`
   * @throws ArithmeticException if `divisor==0`, or `roundingMode==ROUND_UNNECESSARY` and `this.scale()` is insufficient to represent the result of the division exactly.
   * @throws IllegalArgumentException if `roundingMode` does not represent a valid rounding mode.
   */
  public BigDecimal divide(BigDecimal divisor, int roundingMode);

  /**
   * Returns a `BigDecimal` whose value is `(this / divisor)`, and whose scale is `this.scale()`.
   * @param divisor value by which this `BigDecimal` is to be divided.
   * @param roundingMode rounding mode to apply.
   * @return `this / divisor`
   * @throws ArithmeticException if `divisor==0`, or `roundingMode==RoundingMode.UNNECESSARY` and `this.scale()` is insufficient to represent the result of the division exactly.
   */
  public BigDecimal divide(BigDecimal divisor, RoundingMode roundingMode);

  /**
   * Returns a `BigDecimal` whose value is `(this / divisor)`, and whose preferred scale is `(this.scale() - divisor.scale())`; if the exact quotient cannot be represented (because it has a non-terminating decimal expansion) an `ArithmeticException` is thrown.
   * @param divisor value by which this `BigDecimal` is to be divided.
   * @throws ArithmeticException if the exact quotient does not have a terminating decimal expansion, including dividing by zero
   * @return `this / divisor`
   */
  public BigDecimal divide(BigDecimal divisor);

  /**
   * Returns a `BigDecimal` whose value is `(this / divisor)`, with rounding according to the context settings.
   * @param divisor value by which this `BigDecimal` is to be divided.
   * @param mc the context to use.
   * @return `this / divisor`, rounded as necessary.
   * @throws ArithmeticException if the result is inexact but the rounding mode is `UNNECESSARY` or `mc.precision == 0` and the quotient has a non-terminating decimal expansion, including dividing by zero
   */
  public BigDecimal divide(BigDecimal divisor, MathContext mc);

  /**
   * Returns a `BigDecimal` whose value is the integer part of the quotient `(this / divisor)` rounded down.
   * @param divisor value by which this `BigDecimal` is to be divided.
   * @return The integer part of `this / divisor`.
   * @throws ArithmeticException if `divisor==0`
   */
  public BigDecimal divideToIntegralValue(BigDecimal divisor);

  /**
   * Returns a `BigDecimal` whose value is the integer part of `(this / divisor)`.
   * @param divisor value by which this `BigDecimal` is to be divided.
   * @param mc the context to use.
   * @return The integer part of `this / divisor`.
   * @throws ArithmeticException if `divisor==0`
   * @throws ArithmeticException if `mc.precision` `>` 0 and the result requires a precision of more than `mc.precision` digits.
   */
  public BigDecimal divideToIntegralValue(BigDecimal divisor, MathContext mc);

  /**
   * Returns a `BigDecimal` whose value is `(this % divisor)`.
   * @param divisor value by which this `BigDecimal` is to be divided.
   * @return `this % divisor`.
   * @throws ArithmeticException if `divisor==0`
   */
  public BigDecimal remainder(BigDecimal divisor);

  /**
   * Returns a `BigDecimal` whose value is `(this % divisor)`, with rounding according to the context settings.
   * @param divisor value by which this `BigDecimal` is to be divided.
   * @param mc the context to use.
   * @return `this % divisor`, rounded as necessary.
   * @throws ArithmeticException if `divisor==0`
   * @throws ArithmeticException if the result is inexact but the rounding mode is `UNNECESSARY`, or `mc.precision` `>` 0 and the result of `this.divideToIntegralValue(divisor)` would require a precision of more than `mc.precision` digits.
   */
  public BigDecimal remainder(BigDecimal divisor, MathContext mc);

  /**
   * Returns a two-element `BigDecimal` array containing the result of `divideToIntegralValue` followed by the result of `remainder` on the two operands.
   * @param divisor value by which this `BigDecimal` is to be divided, and the remainder computed.
   * @return a two element `BigDecimal` array: the quotient (the result of `divideToIntegralValue`) is the initial element and the remainder is the final element.
   * @throws ArithmeticException if `divisor==0`
   */
  public BigDecimal[] divideAndRemainder(BigDecimal divisor);

  /**
   * Returns a two-element `BigDecimal` array containing the result of `divideToIntegralValue` followed by the result of `remainder` on the two operands calculated with rounding according to the context settings.
   * @param divisor value by which this `BigDecimal` is to be divided, and the remainder computed.
   * @param mc the context to use.
   * @return a two element `BigDecimal` array: the quotient (the result of `divideToIntegralValue`) is the initial element and the remainder is the final element.
   * @throws ArithmeticException if `divisor==0`
   * @throws ArithmeticException if the result is inexact but the rounding mode is `UNNECESSARY`, or `mc.precision` `>` 0 and the result of `this.divideToIntegralValue(divisor)` would require a precision of more than `mc.precision` digits.
   */
  public BigDecimal[] divideAndRemainder(BigDecimal divisor, MathContext mc);

  /**
   * Returns an approximation to the square root of `this` with rounding according to the context settings.
   * @param mc the context to use.
   * @return the square root of `this`.
   * @throws ArithmeticException if `this` is less than zero.
   * @throws ArithmeticException if an exact result is requested (`mc.getPrecision()==0`) and there is no finite decimal expansion of the exact result
   * @throws ArithmeticException if `(mc.getRoundingMode()==RoundingMode.UNNECESSARY`) and the exact result cannot fit in `mc.getPrecision()` digits.
   */
  public BigDecimal sqrt(MathContext mc);

  /**
   * Returns an approximation to the `n`^(th) root of `this` with rounding according to the context settings.
   * @param n the root degree
   * @param mc the context to use.
   * @return the `n`^(th) root of `this`.
   * @throws ArithmeticException if `n == 0 || n == Integer.MIN_VALUE`.
   * @throws ArithmeticException if `n` is even and `this` is negative.
   * @throws ArithmeticException if `n` is negative and `this` is zero.
   * @throws ArithmeticException if an exact result is requested (`mc.getPrecision() == 0`) and there is no finite decimal expansion of the exact result
   * @throws ArithmeticException if `(mc.getRoundingMode() == RoundingMode.UNNECESSARY`) and the exact result cannot fit in `mc.getPrecision()` digits.
   */
  public BigDecimal rootn(int n, MathContext mc);

  /**
   * Returns a `BigDecimal` whose value is `(this^(n))`, The power is computed exactly, to unlimited precision.
   * @param n power to raise this `BigDecimal` to.
   * @return `this^(n)`
   * @throws ArithmeticException if `n` is out of range.
   */
  public BigDecimal pow(int n);

  /**
   * Returns a `BigDecimal` whose value is `(this^(n))`.
   * @param n power to raise this `BigDecimal` to.
   * @param mc the context to use.
   * @return `this^(n)` using the ANSI standard X3.274-1996 algorithm
   * @throws ArithmeticException if the result is inexact but the rounding mode is `UNNECESSARY`, or `n` is out of range.
   */
  public BigDecimal pow(int n, MathContext mc);

  /**
   * Returns a `BigDecimal` whose value is the absolute value of this `BigDecimal`, and whose scale is `this.scale()`.
   * @return `abs(this)`
   */
  public BigDecimal abs();

  /**
   * Returns a `BigDecimal` whose value is the absolute value of this `BigDecimal`, with rounding according to the context settings.
   * @param mc the context to use.
   * @return `abs(this)`, rounded as necessary.
   */
  public BigDecimal abs(MathContext mc);

  /**
   * Returns a `BigDecimal` whose value is `(-this)`, and whose scale is `this.scale()`.
   * @return `-this`.
   */
  public BigDecimal negate();

  /**
   * Returns a `BigDecimal` whose value is `(-this)`, with rounding according to the context settings.
   * @param mc the context to use.
   * @return `-this`, rounded as necessary.
   */
  public BigDecimal negate(MathContext mc);

  /**
   * Returns a `BigDecimal` whose value is `(+this)`, and whose scale is `this.scale()`.
   * @return `this`.
   */
  public BigDecimal plus();

  /**
   * Returns a `BigDecimal` whose value is `(+this)`, with rounding according to the context settings.
   * @param mc the context to use.
   * @return `this`, rounded as necessary. A zero result will have a scale of 0.
   */
  public BigDecimal plus(MathContext mc);

  /**
   * Returns the signum function of this `BigDecimal`.
   * @return -1, 0, or 1 as the value of this `BigDecimal` is negative, zero, or positive.
   */
  public int signum();

  /**
   * Returns the scale of this `BigDecimal`.
   * @return the scale of this `BigDecimal`.
   */
  public int scale();

  /**
   * Returns the precision of this `BigDecimal`.
   * @return the precision of this `BigDecimal`.
   */
  public int precision();

  /**
   * Returns a `BigInteger` whose value is the unscaled value of this `BigDecimal`.
   * @return the unscaled value of this `BigDecimal`.
   */
  public BigInteger unscaledValue();

  /**
   * Rounding mode to round away from zero.
   */
  public static final int ROUND_UP;

  /**
   * Rounding mode to round towards zero.
   */
  public static final int ROUND_DOWN;

  /**
   * Rounding mode to round towards positive infinity.
   */
  public static final int ROUND_CEILING;

  /**
   * Rounding mode to round towards negative infinity.
   */
  public static final int ROUND_FLOOR;

  /**
   * Rounding mode to round towards `"nearest neighbor"` unless both neighbors are equidistant, in which case round up.
   */
  public static final int ROUND_HALF_UP;

  /**
   * Rounding mode to round towards `"nearest neighbor"` unless both neighbors are equidistant, in which case round down.
   */
  public static final int ROUND_HALF_DOWN;

  /**
   * Rounding mode to round towards the `"nearest neighbor"` unless both neighbors are equidistant, in which case, round towards the even neighbor.
   */
  public static final int ROUND_HALF_EVEN;

  /**
   * Rounding mode to assert that the requested operation has an exact result, hence no rounding is necessary.
   */
  public static final int ROUND_UNNECESSARY;

  /**
   * Returns a `BigDecimal` rounded according to the `MathContext` settings.
   * @param mc the context to use.
   * @return a `BigDecimal` rounded according to the `MathContext` settings.
   */
  public BigDecimal round(MathContext mc);

  /**
   * Returns a `BigDecimal` whose scale is the specified value, and whose unscaled value is determined by multiplying or dividing this `BigDecimal`'s unscaled value by the appropriate power of ten to maintain its overall value.
   * @param newScale scale of the `BigDecimal` value to be returned.
   * @param roundingMode The rounding mode to apply.
   * @return a `BigDecimal` whose scale is the specified value, and whose unscaled value is determined by multiplying or dividing this `BigDecimal`'s unscaled value by the appropriate power of ten to maintain its overall value.
   * @throws ArithmeticException if `roundingMode==UNNECESSARY` and the specified scaling operation would require rounding.
   */
  public BigDecimal setScale(int newScale, RoundingMode roundingMode);

  /**
   * Returns a `BigDecimal` whose scale is the specified value, and whose unscaled value is determined by multiplying or dividing this `BigDecimal`'s unscaled value by the appropriate power of ten to maintain its overall value.
   * @param newScale scale of the `BigDecimal` value to be returned.
   * @param roundingMode The rounding mode to apply.
   * @return a `BigDecimal` whose scale is the specified value, and whose unscaled value is determined by multiplying or dividing this `BigDecimal`'s unscaled value by the appropriate power of ten to maintain its overall value.
   * @throws ArithmeticException if `roundingMode==ROUND_UNNECESSARY` and the specified scaling operation would require rounding.
   * @throws IllegalArgumentException if `roundingMode` does not represent a valid rounding mode.
   */
  public BigDecimal setScale(int newScale, int roundingMode);

  /**
   * Returns a `BigDecimal` whose scale is the specified value, and whose value is numerically equal to this `BigDecimal`'s.
   * @param newScale scale of the `BigDecimal` value to be returned.
   * @return a `BigDecimal` whose scale is the specified value, and whose unscaled value is determined by multiplying or dividing this `BigDecimal`'s unscaled value by the appropriate power of ten to maintain its overall value.
   * @throws ArithmeticException if the specified scaling operation would require rounding.
   */
  public BigDecimal setScale(int newScale);

  /**
   * Returns a `BigDecimal` which is equivalent to this one with the decimal point moved `n` places to the left.
   * @param n number of places to move the decimal point to the left.
   * @return a `BigDecimal` which is equivalent to this one with the decimal point moved `n` places to the left.
   * @throws ArithmeticException if scale overflows.
   */
  public BigDecimal movePointLeft(int n);

  /**
   * Returns a `BigDecimal` which is equivalent to this one with the decimal point moved `n` places to the right.
   * @param n number of places to move the decimal point to the right.
   * @return a `BigDecimal` which is equivalent to this one with the decimal point moved `n` places to the right.
   * @throws ArithmeticException if scale overflows.
   */
  public BigDecimal movePointRight(int n);

  /**
   * Returns a BigDecimal whose numerical value is equal to (`this` * 10^(n)).
   * @param n the exponent power of ten to scale by
   * @return a BigDecimal whose numerical value is equal to (`this` * 10^(n))
   * @throws ArithmeticException if the scale would be outside the range of a 32-bit integer.
   */
  public BigDecimal scaleByPowerOfTen(int n);

  /**
   * Returns a `BigDecimal` which is numerically equal to this one but with any trailing zeros removed from the representation.
   * @return a numerically equal `BigDecimal` with any trailing zeros removed.
   * @throws ArithmeticException if scale overflows.
   */
  public BigDecimal stripTrailingZeros();

  /**
   * Compares this `BigDecimal` numerically with the specified `BigDecimal`.
   * @param val `BigDecimal` to which this `BigDecimal` is to be compared.
   * @return -1, 0, or 1 as this `BigDecimal` is numerically less than, equal to, or greater than `val`.
   */
  public int compareTo(BigDecimal val);

  /**
   * Compares this `BigDecimal` with the specified `Object` for equality.
   * @param x `Object` to which this `BigDecimal` is to be compared.
   * @return `true` if and only if the specified `Object` is a `BigDecimal` whose value and scale are equal to this `BigDecimal`'s.
   */
  public boolean equals(Object x);

  /**
   * Returns the minimum of this `BigDecimal` and `val`.
   * @param val value with which the minimum is to be computed.
   * @return the `BigDecimal` whose value is the lesser of this `BigDecimal` and `val`. If they are equal, as defined by the `compareTo` method, `this` is returned.
   */
  public BigDecimal min(BigDecimal val);

  /**
   * Returns the maximum of this `BigDecimal` and `val`.
   * @param val value with which the maximum is to be computed.
   * @return the `BigDecimal` whose value is the greater of this `BigDecimal` and `val`. If they are equal, as defined by the `compareTo` method, `this` is returned.
   */
  public BigDecimal max(BigDecimal val);

  /**
   * Returns the hash code for this `BigDecimal`.
   * @return hash code for this `BigDecimal`.
   */
  public int hashCode();

  /**
   * Returns the string representation of this `BigDecimal`, using scientific notation if an exponent is needed.
   * @return string representation of this `BigDecimal`.
   */
  public String toString();

  /**
   * Returns a string representation of this `BigDecimal`, using engineering notation if an exponent is needed.
   * @return string representation of this `BigDecimal`, using engineering notation if an exponent is needed.
   */
  public String toEngineeringString();

  /**
   * Returns a string representation of this `BigDecimal` without an exponent field.
   * @return a string representation of this `BigDecimal` without an exponent field.
   */
  public String toPlainString();

  /**
   * Converts this `BigDecimal` to a `BigInteger`.
   * @return this `BigDecimal` converted to a `BigInteger`.
   */
  public BigInteger toBigInteger();

  /**
   * Converts this `BigDecimal` to a `BigInteger`, checking for lost information.
   * @return this `BigDecimal` converted to a `BigInteger`.
   * @throws ArithmeticException if `this` has a nonzero fractional part.
   */
  public BigInteger toBigIntegerExact();

  /**
   * Converts this `BigDecimal` to a `long`.
   * @return this `BigDecimal` converted to a `long`.
   */
  public long longValue();

  /**
   * Converts this `BigDecimal` to a `long`, checking for lost information.
   * @return this `BigDecimal` converted to a `long`.
   * @throws ArithmeticException if `this` has a nonzero fractional part, or will not fit in a `long`.
   */
  public long longValueExact();

  /**
   * Converts this `BigDecimal` to an `int`.
   * @return this `BigDecimal` converted to an `int`.
   */
  public int intValue();

  /**
   * Converts this `BigDecimal` to an `int`, checking for lost information.
   * @return this `BigDecimal` converted to an `int`.
   * @throws ArithmeticException if `this` has a nonzero fractional part, or will not fit in an `int`.
   */
  public int intValueExact();

  /**
   * Converts this `BigDecimal` to a `short`, checking for lost information.
   * @return this `BigDecimal` converted to a `short`.
   * @throws ArithmeticException if `this` has a nonzero fractional part, or will not fit in a `short`.
   */
  public short shortValueExact();

  /**
   * Converts this `BigDecimal` to a `byte`, checking for lost information.
   * @return this `BigDecimal` converted to a `byte`.
   * @throws ArithmeticException if `this` has a nonzero fractional part, or will not fit in a `byte`.
   */
  public byte byteValueExact();

  /**
   * Converts this `BigDecimal` to a `float`.
   * @return this `BigDecimal` converted to a `float`.
   */
  public float floatValue();

  /**
   * Converts this `BigDecimal` to a `double`.
   * @return this `BigDecimal` converted to a `double`.
   */
  public double doubleValue();

  /**
   * Returns the size of an ulp, a unit in the last place, of this `BigDecimal`.
   * @return the size of an ulp of `this`
   */
  public BigDecimal ulp();
}
