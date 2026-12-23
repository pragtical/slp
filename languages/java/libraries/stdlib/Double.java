/**
 * The `Double` class is the `wrapper class` for values of the primitive type `double`.
 */
public class Double extends Number, Comparable, Constable, ConstantDesc {

  /**
   * A constant holding the positive infinity of type `double`.
   */
  public static final double POSITIVE_INFINITY;

  /**
   * A constant holding the negative infinity of type `double`.
   */
  public static final double NEGATIVE_INFINITY;

  /**
   * A constant holding a Not-a-Number (NaN) value of type `double`.
   */
  public static final double NaN;

  /**
   * A constant holding the largest positive finite value of type `double`, (2-2^(-52))·2^(1023).
   */
  public static final double MAX_VALUE;

  /**
   * A constant holding the smallest positive normal value of type `double`, 2^(-1022).
   */
  public static final double MIN_NORMAL;

  /**
   * A constant holding the smallest positive nonzero value of type `double`, 2^(-1074).
   */
  public static final double MIN_VALUE;

  /**
   * The number of bits used to represent a `double` value, {@value}.
   */
  public static final int SIZE;

  /**
   * The number of bits in the significand of a `double` value, {@value}.
   */
  public static final int PRECISION;

  /**
   * Maximum exponent a finite `double` variable may have, {@value}.
   */
  public static final int MAX_EXPONENT;

  /**
   * Minimum exponent a normalized `double` variable may have, {@value}.
   */
  public static final int MIN_EXPONENT;

  /**
   * The number of bytes used to represent a `double` value, {@value}.
   */
  public static final int BYTES;

  /**
   * The `Class` instance representing the primitive type `double`.
   */
  public static final Class<Double> TYPE;

  /**
   * Returns a string representation of the `double` argument.
   * @param d the `double` to be converted.
   * @return a string representation of the argument.
   */
  public static String toString(double d);

  /**
   * Returns a hexadecimal string representation of the `double` argument.
   * @param d the `double` to be converted.
   * @return a hex string representation of the argument.
   */
  public static String toHexString(double d);

  /**
   * Returns a `Double` object holding the `double` value represented by the argument string `s`.
   * @param s the string to be parsed.
   * @return a `Double` object holding the value represented by the `String` argument.
   * @throws NumberFormatException if the string does not contain a parsable number.
   */
  public static Double valueOf(String s);

  /**
   * Returns a `Double` instance representing the specified `double` value.
   * @param d a double value.
   * @return a `Double` instance representing `d`.
   */
  public static Double valueOf(double d);

  /**
   * Returns a new `double` initialized to the value represented by the specified `String`, as performed by the `valueOf` method of class `Double`.
   * @param s the string to be parsed.
   * @return the `double` value represented by the string argument.
   * @throws NullPointerException if the string is null
   * @throws NumberFormatException if the string does not contain a parsable `double`.
   */
  public static double parseDouble(String s);

  /**
   * Returns `true` if the specified number is a Not-a-Number (NaN) value, `false` otherwise.
   * @param v the value to be tested.
   * @return `true` if the value of the argument is NaN; `false` otherwise.
   */
  public static boolean isNaN(double v);

  /**
   * Returns `true` if the specified number is infinitely large in magnitude, `false` otherwise.
   * @param v the value to be tested.
   * @return `true` if the value of the argument is positive infinity or negative infinity; `false` otherwise.
   */
  public static boolean isInfinite(double v);

  /**
   * Returns `true` if the argument is a finite floating-point value; returns `false` otherwise (for NaN and infinity arguments).
   * @param d the `double` value to be tested
   * @return `true` if the argument is a finite floating-point value, `false` otherwise.
   */
  public static boolean isFinite(double d);

  /**
   * Constructs a newly allocated `Double` object that represents the primitive `double` argument.
   * @param value the value to be represented by the `Double`.
   */
  public Double(double value);

  /**
   * Constructs a newly allocated `Double` object that represents the floating-point value of type `double` represented by the string.
   * @param s a string to be converted to a `Double`.
   * @throws NumberFormatException if the string does not contain a parsable number.
   */
  public Double(String s);

  /**
   * Returns `true` if this `Double` value is a Not-a-Number (NaN), `false` otherwise.
   * @return `true` if the value represented by this object is NaN; `false` otherwise.
   */
  public boolean isNaN();

  /**
   * Returns `true` if this `Double` value is infinitely large in magnitude, `false` otherwise.
   * @return `true` if the value represented by this object is positive infinity or negative infinity; `false` otherwise.
   */
  public boolean isInfinite();

  /**
   * Returns a string representation of this `Double` object.
   * @return a `String` representation of this object.
   */
  public String toString();

  /**
   * Returns the value of this `Double` as a `byte` after a narrowing primitive conversion.
   * @return the `double` value represented by this object converted to type `byte`
   */
  public byte byteValue();

  /**
   * Returns the value of this `Double` as a `short` after a narrowing primitive conversion.
   * @return the `double` value represented by this object converted to type `short`
   */
  public short shortValue();

  /**
   * Returns the value of this `Double` as an `int` after a narrowing primitive conversion.
   * @return the `double` value represented by this object converted to type `int`
   */
  public int intValue();

  /**
   * Returns the value of this `Double` as a `long` after a narrowing primitive conversion.
   * @return the `double` value represented by this object converted to type `long`
   */
  public long longValue();

  /**
   * Returns the value of this `Double` as a `float` after a narrowing primitive conversion.
   * @return the `double` value represented by this object converted to type `float`
   */
  public float floatValue();

  /**
   * Returns the `double` value of this `Double` object.
   * @return the `double` value represented by this object
   */
  public double doubleValue();

  /**
   * Returns a hash code for this `Double` object.
   * @return a `hash code` value for this object.
   */
  public int hashCode();

  /**
   * Returns a hash code for a `double` value; compatible with `Double.hashCode()`.
   * @param value the value to hash
   * @return a hash code value for a `double` value.
   */
  public static int hashCode(double value);

  /**
   * Compares this object against the specified object.
   */
  public boolean equals(Object obj);

  /**
   * Returns a representation of the specified floating-point value according to the IEEE 754 floating-point "double format" bit layout.
   * @param value a `double` precision floating-point number.
   * @return the bits that represent the floating-point number.
   */
  public static long doubleToLongBits(double value);

  /**
   * Returns a representation of the specified floating-point value according to the IEEE 754 floating-point "double format" bit layout, preserving Not-a-Number (NaN) values.
   * @param value a `double` precision floating-point number.
   * @return the bits that represent the floating-point number.
   */
  public static long doubleToRawLongBits(double value);

  /**
   * Returns the `double` value corresponding to a given bit representation.
   * @param bits any `long` integer.
   * @return the `double` floating-point value with the same bit pattern.
   */
  public static double longBitsToDouble(long bits);

  /**
   * Compares two `Double` objects numerically.
   * @param anotherDouble the `Double` to be compared.
   * @return the value `0` if `anotherDouble` is numerically equal to this `Double`; a value less than `0` if this `Double` is numerically less than `anotherDouble`; and a value greater than `0` if this `Double` is numerically greater than `anotherDouble`.
   */
  public int compareTo(Double anotherDouble);

  /**
   * Compares the two specified `double` values.
   * @param d1 the first `double` to compare
   * @param d2 the second `double` to compare
   * @return the value `0` if `d1` is numerically equal to `d2`; a value less than `0` if `d1` is numerically less than `d2`; and a value greater than `0` if `d1` is numerically greater than `d2`.
   */
  public static int compare(double d1, double d2);

  /**
   * Adds two `double` values together as per the + operator.
   * @param a the first operand
   * @param b the second operand
   * @return the sum of `a` and `b`
   */
  public static double sum(double a, double b);

  /**
   * Returns the greater of two `double` values as if by calling `Math.max`.
   * @param a the first operand
   * @param b the second operand
   * @return the greater of `a` and `b`
   */
  public static double max(double a, double b);

  /**
   * Returns the smaller of two `double` values as if by calling `Math.min`.
   * @param a the first operand
   * @param b the second operand
   * @return the smaller of `a` and `b`.
   */
  public static double min(double a, double b);

  /**
   * Returns an `Optional` containing the nominal descriptor for this instance, which is the instance itself.
   * @return an `Optional` describing the `Double` instance
   */
  public Optional<Double> describeConstable();

  /**
   * Resolves this instance as a `ConstantDesc`, the result of which is the instance itself.
   * @param lookup ignored
   * @return the `Double` instance
   */
  public Double resolveConstantDesc(MethodHandles.Lookup lookup);
}
