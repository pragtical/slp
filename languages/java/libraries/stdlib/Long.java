/**
 * The `Long` class is the `wrapper class` for values of the primitive type `long`.
 */
public class Long extends Number, Comparable, Constable, ConstantDesc {

  /**
   * A constant holding the minimum value a `long` can have, -2^(63).
   */
  public static final long MIN_VALUE;

  /**
   * A constant holding the maximum value a `long` can have, 2^(63)-1.
   */
  public static final long MAX_VALUE;

  /**
   * The `Class` instance representing the primitive type `long`.
   */
  public static final Class<Long> TYPE;

  /**
   * Returns a string representation of the first argument in the radix specified by the second argument.
   * @param i a `long` to be converted to a string.
   * @param radix the radix to use in the string representation.
   * @return a string representation of the argument in the specified radix.
   */
  public static String toString(long i, int radix);

  /**
   * Returns a string representation of the first argument as an unsigned integer value in the radix specified by the second argument.
   * @param i an integer to be converted to an unsigned string.
   * @param radix the radix to use in the string representation.
   * @return an unsigned string representation of the argument in the specified radix.
   */
  public static String toUnsignedString(long i, int radix);

  /**
   * Returns a string representation of the `long` argument as an unsigned integer in base 16.
   * @param i a `long` to be converted to a string.
   * @return the string representation of the unsigned `long` value represented by the argument in hexadecimal (base 16).
   */
  public static String toHexString(long i);

  /**
   * Returns a string representation of the `long` argument as an unsigned integer in base 8.
   * @param i a `long` to be converted to a string.
   * @return the string representation of the unsigned `long` value represented by the argument in octal (base 8).
   */
  public static String toOctalString(long i);

  /**
   * Returns a string representation of the `long` argument as an unsigned integer in base 2.
   * @param i a `long` to be converted to a string.
   * @return the string representation of the unsigned `long` value represented by the argument in binary (base 2).
   */
  public static String toBinaryString(long i);

  /**
   * Returns a `String` object representing the specified `long`.
   * @param i a `long` to be converted.
   * @return a string representation of the argument in base 10.
   */
  public static String toString(long i);

  /**
   * Returns a string representation of the argument as an unsigned decimal value.
   * @param i an integer to be converted to an unsigned string.
   * @return an unsigned string representation of the argument.
   */
  public static String toUnsignedString(long i);

  /**
   * Parses the string argument as a signed `long` in the radix specified by the second argument.
   * @param s the `String` containing the `long` representation to be parsed.
   * @param radix the radix to be used while parsing `s`.
   * @return the `long` represented by the string argument in the specified radix.
   * @throws NumberFormatException if the string does not contain a parsable `long`.
   */
  public static long parseLong(String s, int radix);

  /**
   * Parses the `CharSequence` argument as a signed `long` in the specified `radix`, beginning at the specified `beginIndex` and extending to `endIndex - 1`.
   * @param s the `CharSequence` containing the `long` representation to be parsed
   * @param beginIndex the beginning index, inclusive.
   * @param endIndex the ending index, exclusive.
   * @param radix the radix to be used while parsing `s`.
   * @return the signed `long` represented by the subsequence in the specified radix.
   * @throws NullPointerException if `s` is null.
   * @throws IndexOutOfBoundsException if `beginIndex` is negative, or if `beginIndex` is greater than `endIndex` or if `endIndex` is greater than `s.length()`.
   * @throws NumberFormatException if the `CharSequence` does not contain a parsable `long` in the specified `radix`, or if `radix` is either smaller than `java.lang.Character#MIN_RADIX` or larger than `java.lang.Character#MAX_RADIX`.
   */
  public static long parseLong(CharSequence s, int beginIndex, int endIndex, int radix);

  /**
   * Parses the string argument as a signed decimal `long`.
   * @param s a `String` containing the `long` representation to be parsed
   * @return the `long` represented by the argument in decimal.
   * @throws NumberFormatException if the string does not contain a parsable `long`.
   */
  public static long parseLong(String s);

  /**
   * Parses the string argument as an unsigned `long` in the radix specified by the second argument.
   * @param s the `String` containing the unsigned integer representation to be parsed
   * @param radix the radix to be used while parsing `s`.
   * @return the unsigned `long` represented by the string argument in the specified radix.
   * @throws NumberFormatException if the `String` does not contain a parsable `long`.
   */
  public static long parseUnsignedLong(String s, int radix);

  /**
   * Parses the `CharSequence` argument as an unsigned `long` in the specified `radix`, beginning at the specified `beginIndex` and extending to `endIndex - 1`.
   * @param s the `CharSequence` containing the unsigned `long` representation to be parsed
   * @param beginIndex the beginning index, inclusive.
   * @param endIndex the ending index, exclusive.
   * @param radix the radix to be used while parsing `s`.
   * @return the unsigned `long` represented by the subsequence in the specified radix.
   * @throws NullPointerException if `s` is null.
   * @throws IndexOutOfBoundsException if `beginIndex` is negative, or if `beginIndex` is greater than `endIndex` or if `endIndex` is greater than `s.length()`.
   * @throws NumberFormatException if the `CharSequence` does not contain a parsable unsigned `long` in the specified `radix`, or if `radix` is either smaller than `java.lang.Character#MIN_RADIX` or larger than `java.lang.Character#MAX_RADIX`.
   */
  public static long parseUnsignedLong(CharSequence s, int beginIndex, int endIndex, int radix);

  /**
   * Parses the string argument as an unsigned decimal `long`.
   * @param s a `String` containing the unsigned `long` representation to be parsed
   * @return the unsigned `long` value represented by the decimal string argument
   * @throws NumberFormatException if the string does not contain a parsable unsigned integer.
   */
  public static long parseUnsignedLong(String s);

  /**
   * Returns a `Long` object holding the value extracted from the specified `String` when parsed with the radix given by the second argument.
   * @param s the string to be parsed
   * @param radix the radix to be used in interpreting `s`
   * @return a `Long` object holding the value represented by the string argument in the specified radix.
   * @throws NumberFormatException If the `String` does not contain a parsable `long`.
   */
  public static Long valueOf(String s, int radix);

  /**
   * Returns a `Long` object holding the value of the specified `String`.
   * @param s the string to be parsed.
   * @return a `Long` object holding the value represented by the string argument.
   * @throws NumberFormatException If the string cannot be parsed as a `long`.
   */
  public static Long valueOf(String s);

  /**
   * Returns a `Long` instance representing the specified `long` value.
   * @param l a long value.
   * @return a `Long` instance representing `l`.
   */
  public static Long valueOf(long l);

  /**
   * Decodes a `String` into a `Long`.
   * @param nm the `String` to decode.
   * @return a `Long` object holding the `long` value represented by `nm`
   * @throws NumberFormatException if the `String` does not contain a parsable `long`.
   */
  public static Long decode(String nm);

  /**
   * Constructs a newly allocated `Long` object that represents the specified `long` argument.
   * @param value the value to be represented by the `Long` object.
   */
  public Long(long value);

  /**
   * Constructs a newly allocated `Long` object that represents the `long` value indicated by the `String` parameter.
   * @param s the `String` to be converted to a `Long`.
   * @throws NumberFormatException if the `String` does not contain a parsable `long`.
   */
  public Long(String s);

  /**
   * Returns the value of this `Long` as a `byte` after a narrowing primitive conversion.
   */
  public byte byteValue();

  /**
   * Returns the value of this `Long` as a `short` after a narrowing primitive conversion.
   */
  public short shortValue();

  /**
   * Returns the value of this `Long` as an `int` after a narrowing primitive conversion.
   */
  public int intValue();

  /**
   * Returns the value of this `Long` as a `long` value.
   */
  public long longValue();

  /**
   * Returns the value of this `Long` as a `float` after a widening primitive conversion.
   */
  public float floatValue();

  /**
   * Returns the value of this `Long` as a `double` after a widening primitive conversion.
   */
  public double doubleValue();

  /**
   * Returns a `String` object representing this `Long`'s value.
   * @return a string representation of the value of this object in base 10.
   */
  public String toString();

  /**
   * Returns a hash code for this `Long`.
   * @return a hash code value for this object.
   */
  public int hashCode();

  /**
   * Returns a hash code for a `long` value; compatible with `Long.hashCode()`.
   * @param value the value to hash
   * @return a hash code value for a `long` value.
   */
  public static int hashCode(long value);

  /**
   * Compares this object to the specified object.
   * @param obj the object to compare with.
   * @return `true` if the objects are the same; `false` otherwise.
   */
  public boolean equals(Object obj);

  /**
   * Determines the `long` value of the system property with the specified name.
   * @param nm property name.
   * @return the `Long` value of the property.
   */
  public static Long getLong(String nm);

  /**
   * Determines the `long` value of the system property with the specified name.
   * @param nm property name.
   * @param val default value.
   * @return the `Long` value of the property.
   */
  public static Long getLong(String nm, long val);

  /**
   * Returns the `long` value of the system property with the specified name.
   * @param nm property name.
   * @param val default value.
   * @return the `Long` value of the property.
   */
  public static Long getLong(String nm, Long val);

  /**
   * Compares two `Long` objects numerically.
   * @param anotherLong the `Long` to be compared.
   */
  public int compareTo(Long anotherLong);

  /**
   * Compares two `long` values numerically.
   * @param x the first `long` to compare
   * @param y the second `long` to compare
   * @return the value `0` if `x == y`; a value less than `0` if `x < y`; and a value greater than `0` if `x > y`
   */
  public static int compare(long x, long y);

  /**
   * Compares two `long` values numerically treating the values as unsigned.
   * @param x the first `long` to compare
   * @param y the second `long` to compare
   * @return the value `0` if `x == y`; a value less than `0` if `x < y` as unsigned values; and a value greater than `0` if `x > y` as unsigned values
   */
  public static int compareUnsigned(long x, long y);

  /**
   * Returns the unsigned quotient of dividing the first argument by the second where each argument and the result is interpreted as an unsigned value.
   * @param dividend the value to be divided
   * @param divisor the value doing the dividing
   * @return the unsigned quotient of the first argument divided by the second argument
   * @throws ArithmeticException if the divisor is zero
   */
  public static long divideUnsigned(long dividend, long divisor);

  /**
   * Returns the unsigned remainder from dividing the first argument by the second where each argument and the result is interpreted as an unsigned value.
   * @param dividend the value to be divided
   * @param divisor the value doing the dividing
   * @return the unsigned remainder of the first argument divided by the second argument
   * @throws ArithmeticException if the divisor is zero
   */
  public static long remainderUnsigned(long dividend, long divisor);

  /**
   * The number of bits used to represent a `long` value in two's complement binary form.
   */
  public static final int SIZE;

  /**
   * The number of bytes used to represent a `long` value in two's complement binary form.
   */
  public static final int BYTES;

  /**
   * Returns a `long` value with at most a single one-bit, in the position of the highest-order ("leftmost") one-bit in the specified `long` value.
   * @param i the value whose highest one bit is to be computed
   * @return a `long` value with a single one-bit, in the position of the highest-order one-bit in the specified value, or zero if the specified value is itself equal to zero.
   */
  public static long highestOneBit(long i);

  /**
   * Returns a `long` value with at most a single one-bit, in the position of the lowest-order ("rightmost") one-bit in the specified `long` value.
   * @param i the value whose lowest one bit is to be computed
   * @return a `long` value with a single one-bit, in the position of the lowest-order one-bit in the specified value, or zero if the specified value is itself equal to zero.
   */
  public static long lowestOneBit(long i);

  /**
   * Returns the number of zero bits preceding the highest-order ("leftmost") one-bit in the two's complement binary representation of the specified `long` value.
   * @param i the value whose number of leading zeros is to be computed
   * @return the number of zero bits preceding the highest-order ("leftmost") one-bit in the two's complement binary representation of the specified `long` value, or 64 if the value is equal to zero.
   */
  public static int numberOfLeadingZeros(long i);

  /**
   * Returns the number of zero bits following the lowest-order ("rightmost") one-bit in the two's complement binary representation of the specified `long` value.
   * @param i the value whose number of trailing zeros is to be computed
   * @return the number of zero bits following the lowest-order ("rightmost") one-bit in the two's complement binary representation of the specified `long` value, or 64 if the value is equal to zero.
   */
  public static int numberOfTrailingZeros(long i);

  /**
   * Returns the number of one-bits in the two's complement binary representation of the specified `long` value.
   * @param i the value whose bits are to be counted
   * @return the number of one-bits in the two's complement binary representation of the specified `long` value.
   */
  public static int bitCount(long i);

  /**
   * Returns the value obtained by rotating the two's complement binary representation of the specified `long` value left by the specified number of bits.
   * @param i the value whose bits are to be rotated left
   * @param distance the number of bit positions to rotate left
   * @return the value obtained by rotating the two's complement binary representation of the specified `long` value left by the specified number of bits.
   */
  public static long rotateLeft(long i, int distance);

  /**
   * Returns the value obtained by rotating the two's complement binary representation of the specified `long` value right by the specified number of bits.
   * @param i the value whose bits are to be rotated right
   * @param distance the number of bit positions to rotate right
   * @return the value obtained by rotating the two's complement binary representation of the specified `long` value right by the specified number of bits.
   */
  public static long rotateRight(long i, int distance);

  /**
   * Returns the value obtained by reversing the order of the bits in the two's complement binary representation of the specified `long` value.
   * @param i the value to be reversed
   * @return the value obtained by reversing order of the bits in the specified `long` value.
   */
  public static long reverse(long i);

  /**
   * Returns the value obtained by compressing the bits of the specified `long` value, `i`, in accordance with the specified bit mask.
   * @param i the value whose bits are to be compressed
   * @param mask the bit mask
   * @return the compressed value
   */
  public static long compress(long i, long mask);

  /**
   * Returns the value obtained by expanding the bits of the specified `long` value, `i`, in accordance with the specified bit mask.
   * @param i the value whose bits are to be expanded
   * @param mask the bit mask
   * @return the expanded value
   */
  public static long expand(long i, long mask);

  /**
   * Returns the signum function of the specified `long` value.
   * @param i the value whose signum is to be computed
   * @return the signum function of the specified `long` value.
   */
  public static int signum(long i);

  /**
   * Returns the value obtained by reversing the order of the bytes in the two's complement representation of the specified `long` value.
   * @param i the value whose bytes are to be reversed
   * @return the value obtained by reversing the bytes in the specified `long` value.
   */
  public static long reverseBytes(long i);

  /**
   * Adds two `long` values together as per the + operator.
   * @param a the first operand
   * @param b the second operand
   * @return the sum of `a` and `b`
   */
  public static long sum(long a, long b);

  /**
   * Returns the greater of two `long` values as if by calling `Math.max`.
   * @param a the first operand
   * @param b the second operand
   * @return the greater of `a` and `b`
   */
  public static long max(long a, long b);

  /**
   * Returns the smaller of two `long` values as if by calling `Math.min`.
   * @param a the first operand
   * @param b the second operand
   * @return the smaller of `a` and `b`
   */
  public static long min(long a, long b);

  /**
   * Returns an `Optional` containing the nominal descriptor for this instance, which is the instance itself.
   * @return an `Optional` describing the `Long` instance
   */
  public Optional<Long> describeConstable();

  /**
   * Resolves this instance as a `ConstantDesc`, the result of which is the instance itself.
   * @param lookup ignored
   * @return the `Long` instance
   */
  public Long resolveConstantDesc(MethodHandles.Lookup lookup);
}
