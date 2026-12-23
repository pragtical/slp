/**
 * The `Float` class is the `wrapper class` for values of the primitive type `float`.
 */
public class Float extends Number, Comparable, Constable, ConstantDesc {

  /**
   * A constant holding the positive infinity of type `float`.
   */
  public static final float POSITIVE_INFINITY;

  /**
   * A constant holding the negative infinity of type `float`.
   */
  public static final float NEGATIVE_INFINITY;

  /**
   * A constant holding a Not-a-Number (NaN) value of type `float`.
   */
  public static final float NaN;

  /**
   * A constant holding the largest positive finite value of type `float`, (2-2^(-23))·2^(127).
   */
  public static final float MAX_VALUE;

  /**
   * A constant holding the smallest positive normal value of type `float`, 2^(-126).
   */
  public static final float MIN_NORMAL;

  /**
   * A constant holding the smallest positive nonzero value of type `float`, 2^(-149).
   */
  public static final float MIN_VALUE;

  /**
   * The number of bits used to represent a `float` value, {@value}.
   */
  public static final int SIZE;

  /**
   * The number of bits in the significand of a `float` value, {@value}.
   */
  public static final int PRECISION;

  /**
   * Maximum exponent a finite `float` variable may have, {@value}.
   */
  public static final int MAX_EXPONENT;

  /**
   * Minimum exponent a normalized `float` variable may have, {@value}.
   */
  public static final int MIN_EXPONENT;

  /**
   * The number of bytes used to represent a `float` value, {@value}.
   */
  public static final int BYTES;

  /**
   * The `Class` instance representing the primitive type `float`.
   */
  public static final Class<Float> TYPE;

  /**
   * Returns a string representation of the `float` argument.
   * @param f the `float` to be converted.
   * @return a string representation of the argument.
   */
  public static String toString(float f);

  /**
   * Returns a hexadecimal string representation of the `float` argument.
   * @param f the `float` to be converted.
   * @return a hex string representation of the argument.
   */
  public static String toHexString(float f);

  /**
   * Returns a `Float` object holding the `float` value represented by the argument string `s`.
   * @param s the string to be parsed.
   * @return a `Float` object holding the value represented by the `String` argument.
   * @throws NumberFormatException if the string does not contain a parsable number.
   */
  public static Float valueOf(String s);

  /**
   * Returns a `Float` instance representing the specified `float` value.
   * @param f a float value.
   * @return a `Float` instance representing `f`.
   */
  public static Float valueOf(float f);

  /**
   * Returns a new `float` initialized to the value represented by the specified `String`, as performed by the `valueOf` method of class `Float`.
   * @param s the string to be parsed.
   * @return the `float` value represented by the string argument.
   * @throws NullPointerException if the string is null
   * @throws NumberFormatException if the string does not contain a parsable `float`.
   */
  public static float parseFloat(String s);

  /**
   * Returns `true` if the specified number is a Not-a-Number (NaN) value, `false` otherwise.
   * @param v the value to be tested.
   * @return `true` if the argument is NaN; `false` otherwise.
   */
  public static boolean isNaN(float v);

  /**
   * Returns `true` if the specified number is infinitely large in magnitude, `false` otherwise.
   * @param v the value to be tested.
   * @return `true` if the argument is positive infinity or negative infinity; `false` otherwise.
   */
  public static boolean isInfinite(float v);

  /**
   * Returns `true` if the argument is a finite floating-point value; returns `false` otherwise (for NaN and infinity arguments).
   * @param f the `float` value to be tested
   * @return `true` if the argument is a finite floating-point value, `false` otherwise.
   */
  public static boolean isFinite(float f);

  /**
   * Constructs a newly allocated `Float` object that represents the primitive `float` argument.
   * @param value the value to be represented by the `Float`.
   */
  public Float(float value);

  /**
   * Constructs a newly allocated `Float` object that represents the argument converted to type `float`.
   * @param value the value to be represented by the `Float`.
   */
  public Float(double value);

  /**
   * Constructs a newly allocated `Float` object that represents the floating-point value of type `float` represented by the string.
   * @param s a string to be converted to a `Float`.
   * @throws NumberFormatException if the string does not contain a parsable number.
   */
  public Float(String s);

  /**
   * Returns `true` if this `Float` value is a Not-a-Number (NaN), `false` otherwise.
   * @return `true` if the value represented by this object is NaN; `false` otherwise.
   */
  public boolean isNaN();

  /**
   * Returns `true` if this `Float` value is infinitely large in magnitude, `false` otherwise.
   * @return `true` if the value represented by this object is positive infinity or negative infinity; `false` otherwise.
   */
  public boolean isInfinite();

  /**
   * Returns a string representation of this `Float` object.
   * @return a `String` representation of this object.
   */
  public String toString();

  /**
   * Returns the value of this `Float` as a `byte` after a narrowing primitive conversion.
   * @return the `float` value represented by this object converted to type `byte`
   */
  public byte byteValue();

  /**
   * Returns the value of this `Float` as a `short` after a narrowing primitive conversion.
   * @return the `float` value represented by this object converted to type `short`
   */
  public short shortValue();

  /**
   * Returns the value of this `Float` as an `int` after a narrowing primitive conversion.
   * @return the `float` value represented by this object converted to type `int`
   */
  public int intValue();

  /**
   * Returns value of this `Float` as a `long` after a narrowing primitive conversion.
   * @return the `float` value represented by this object converted to type `long`
   */
  public long longValue();

  /**
   * Returns the `float` value of this `Float` object.
   * @return the `float` value represented by this object
   */
  public float floatValue();

  /**
   * Returns the value of this `Float` as a `double` after a widening primitive conversion.
   * @return the `float` value represented by this object converted to type `double`
   */
  public double doubleValue();

  /**
   * Returns a hash code for this `Float` object.
   * @return a hash code value for this object.
   */
  public int hashCode();

  /**
   * Returns a hash code for a `float` value; compatible with `Float.hashCode()`.
   * @param value the value to hash
   * @return a hash code value for a `float` value.
   */
  public static int hashCode(float value);

  /**
   * Compares this object against the specified object.
   * @param obj the object to be compared
   * @return `true` if the objects are the same; `false` otherwise.
   */
  public boolean equals(Object obj);

  /**
   * Returns a representation of the specified floating-point value according to the IEEE 754 floating-point "single format" bit layout.
   * @param value a floating-point number.
   * @return the bits that represent the floating-point number.
   */
  public static int floatToIntBits(float value);

  /**
   * Returns a representation of the specified floating-point value according to the IEEE 754 floating-point "single format" bit layout, preserving Not-a-Number (NaN) values.
   * @param value a floating-point number.
   * @return the bits that represent the floating-point number.
   */
  public static int floatToRawIntBits(float value);

  /**
   * Returns the `float` value corresponding to a given bit representation.
   * @param bits an integer.
   * @return the `float` floating-point value with the same bit pattern.
   */
  public static float intBitsToFloat(int bits);

  /**
   * {@return the `float` value closest to the numerical value of the argument, a floating-point binary16 value encoded in a `short`}
   * @param floatBinary16 the binary16 value to convert to `float`
   */
  public static float float16ToFloat(short floatBinary16);

  /**
   * Returns the floating-point binary16 value, encoded in a `short`, closest in value to the argument.
   * @param f the `float` value to convert to binary16
   */
  public static short floatToFloat16(float f);

  /**
   * Compares two `Float` objects numerically.
   * @param anotherFloat the `Float` to be compared.
   * @return the value `0` if `anotherFloat` is numerically equal to this `Float`; a value less than `0` if this `Float` is numerically less than `anotherFloat`; and a value greater than `0` if this `Float` is numerically greater than `anotherFloat`.
   */
  public int compareTo(Float anotherFloat);

  /**
   * Compares the two specified `float` values.
   * @param f1 the first `float` to compare.
   * @param f2 the second `float` to compare.
   * @return the value `0` if `f1` is numerically equal to `f2`; a value less than `0` if `f1` is numerically less than `f2`; and a value greater than `0` if `f1` is numerically greater than `f2`.
   */
  public static int compare(float f1, float f2);

  /**
   * Adds two `float` values together as per the + operator.
   * @param a the first operand
   * @param b the second operand
   * @return the sum of `a` and `b`
   */
  public static float sum(float a, float b);

  /**
   * Returns the greater of two `float` values as if by calling `Math.max`.
   * @param a the first operand
   * @param b the second operand
   * @return the greater of `a` and `b`
   */
  public static float max(float a, float b);

  /**
   * Returns the smaller of two `float` values as if by calling `Math.min`.
   * @param a the first operand
   * @param b the second operand
   * @return the smaller of `a` and `b`
   */
  public static float min(float a, float b);

  /**
   * Returns an `Optional` containing the nominal descriptor for this instance, which is the instance itself.
   * @return an `Optional` describing the `Float` instance
   */
  public Optional<Float> describeConstable();

  /**
   * Resolves this instance as a `ConstantDesc`, the result of which is the instance itself.
   * @param lookup ignored
   * @return the `Float` instance
   */
  public Float resolveConstantDesc(MethodHandles.Lookup lookup);
}
