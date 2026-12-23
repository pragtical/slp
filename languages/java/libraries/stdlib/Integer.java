/**
 * The `Integer` class is the `wrapper class` for values of the primitive type `int`.
 */
public class Integer extends Number, Comparable, Constable, ConstantDesc {

  /**
   * A constant holding the minimum value an `int` can have, -2^(31).
   */
  public static final int MIN_VALUE;

  /**
   * A constant holding the maximum value an `int` can have, 2^(31)-1.
   */
  public static final int MAX_VALUE;

  /**
   * The `Class` instance representing the primitive type `int`.
   */
  public static final Class<Integer> TYPE;

  /**
   * Returns a string representation of the first argument in the radix specified by the second argument.
   * @param i an integer to be converted to a string.
   * @param radix the radix to use in the string representation.
   * @return a string representation of the argument in the specified radix.
   */
  public static String toString(int i, int radix);

  /**
   * Returns a string representation of the first argument as an unsigned integer value in the radix specified by the second argument.
   * @param i an integer to be converted to an unsigned string.
   * @param radix the radix to use in the string representation.
   * @return an unsigned string representation of the argument in the specified radix.
   */
  public static String toUnsignedString(int i, int radix);

  /**
   * Returns a string representation of the integer argument as an unsigned integer in base 16.
   * @param i an integer to be converted to a string.
   * @return the string representation of the unsigned integer value represented by the argument in hexadecimal (base 16).
   */
  public static String toHexString(int i);

  /**
   * Returns a string representation of the integer argument as an unsigned integer in base 8.
   * @param i an integer to be converted to a string.
   * @return the string representation of the unsigned integer value represented by the argument in octal (base 8).
   */
  public static String toOctalString(int i);

  /**
   * Returns a string representation of the integer argument as an unsigned integer in base 2.
   * @param i an integer to be converted to a string.
   * @return the string representation of the unsigned integer value represented by the argument in binary (base 2).
   */
  public static String toBinaryString(int i);

  /**
   * Returns a `String` object representing the specified integer.
   * @param i an integer to be converted.
   * @return a string representation of the argument in base 10.
   */
  public static String toString(int i);

  /**
   * Returns a string representation of the argument as an unsigned decimal value.
   * @param i an integer to be converted to an unsigned string.
   * @return an unsigned string representation of the argument.
   */
  public static String toUnsignedString(int i);

  /**
   * Parses the string argument as a signed integer in the radix specified by the second argument.
   * @param s the `String` containing the integer representation to be parsed
   * @param radix the radix to be used while parsing `s`.
   * @return the integer represented by the string argument in the specified radix.
   * @throws NumberFormatException if the `String` does not contain a parsable `int`.
   */
  public static int parseInt(String s, int radix);

  /**
   * Parses the `CharSequence` argument as a signed `int` in the specified `radix`, beginning at the specified `beginIndex` and extending to `endIndex - 1`.
   * @param s the `CharSequence` containing the `int` representation to be parsed
   * @param beginIndex the beginning index, inclusive.
   * @param endIndex the ending index, exclusive.
   * @param radix the radix to be used while parsing `s`.
   * @return the signed `int` represented by the subsequence in the specified radix.
   * @throws NullPointerException if `s` is null.
   * @throws IndexOutOfBoundsException if `beginIndex` is negative, or if `beginIndex` is greater than `endIndex` or if `endIndex` is greater than `s.length()`.
   * @throws NumberFormatException if the `CharSequence` does not contain a parsable `int` in the specified `radix`, or if `radix` is either smaller than `java.lang.Character#MIN_RADIX` or larger than `java.lang.Character#MAX_RADIX`.
   */
  public static int parseInt(CharSequence s, int beginIndex, int endIndex, int radix);

  /**
   * Parses the string argument as a signed decimal integer.
   * @param s a `String` containing the `int` representation to be parsed
   * @return the integer value represented by the argument in decimal.
   * @throws NumberFormatException if the string does not contain a parsable integer.
   */
  public static int parseInt(String s);

  /**
   * Parses the string argument as an unsigned integer in the radix specified by the second argument.
   * @param s the `String` containing the unsigned integer representation to be parsed
   * @param radix the radix to be used while parsing `s`.
   * @return the integer represented by the string argument in the specified radix.
   * @throws NumberFormatException if the `String` does not contain a parsable `int`.
   */
  public static int parseUnsignedInt(String s, int radix);

  /**
   * Parses the `CharSequence` argument as an unsigned `int` in the specified `radix`, beginning at the specified `beginIndex` and extending to `endIndex - 1`.
   * @param s the `CharSequence` containing the unsigned `int` representation to be parsed
   * @param beginIndex the beginning index, inclusive.
   * @param endIndex the ending index, exclusive.
   * @param radix the radix to be used while parsing `s`.
   * @return the unsigned `int` represented by the subsequence in the specified radix.
   * @throws NullPointerException if `s` is null.
   * @throws IndexOutOfBoundsException if `beginIndex` is negative, or if `beginIndex` is greater than `endIndex` or if `endIndex` is greater than `s.length()`.
   * @throws NumberFormatException if the `CharSequence` does not contain a parsable unsigned `int` in the specified `radix`, or if `radix` is either smaller than `java.lang.Character#MIN_RADIX` or larger than `java.lang.Character#MAX_RADIX`.
   */
  public static int parseUnsignedInt(CharSequence s, int beginIndex, int endIndex, int radix);

  /**
   * Parses the string argument as an unsigned decimal integer.
   * @param s a `String` containing the unsigned `int` representation to be parsed
   * @return the unsigned integer value represented by the argument in decimal.
   * @throws NumberFormatException if the string does not contain a parsable unsigned integer.
   */
  public static int parseUnsignedInt(String s);

  /**
   * Returns an `Integer` object holding the value extracted from the specified `String` when parsed with the radix given by the second argument.
   * @param s the string to be parsed.
   * @param radix the radix to be used in interpreting `s`
   * @return an `Integer` object holding the value represented by the string argument in the specified radix.
   * @throws NumberFormatException if the `String` does not contain a parsable `int`.
   */
  public static Integer valueOf(String s, int radix);

  /**
   * Returns an `Integer` object holding the value of the specified `String`.
   * @param s the string to be parsed.
   * @return an `Integer` object holding the value represented by the string argument.
   * @throws NumberFormatException if the string cannot be parsed as an integer.
   */
  public static Integer valueOf(String s);

  /**
   * Returns an `Integer` instance representing the specified `int` value.
   * @param i an `int` value.
   * @return an `Integer` instance representing `i`.
   */
  public static Integer valueOf(int i);

  /**
   * Constructs a newly allocated `Integer` object that represents the specified `int` value.
   * @param value the value to be represented by the `Integer` object.
   */
  public Integer(int value);

  /**
   * Constructs a newly allocated `Integer` object that represents the `int` value indicated by the `String` parameter.
   * @param s the `String` to be converted to an `Integer`.
   * @throws NumberFormatException if the `String` does not contain a parsable integer.
   */
  public Integer(String s);

  /**
   * Returns the value of this `Integer` as a `byte` after a narrowing primitive conversion.
   */
  public byte byteValue();

  /**
   * Returns the value of this `Integer` as a `short` after a narrowing primitive conversion.
   */
  public short shortValue();

  /**
   * Returns the value of this `Integer` as an `int`.
   */
  public int intValue();

  /**
   * Returns the value of this `Integer` as a `long` after a widening primitive conversion.
   */
  public long longValue();

  /**
   * Returns the value of this `Integer` as a `float` after a widening primitive conversion.
   */
  public float floatValue();

  /**
   * Returns the value of this `Integer` as a `double` after a widening primitive conversion.
   */
  public double doubleValue();

  /**
   * Returns a `String` object representing this `Integer`'s value.
   * @return a string representation of the value of this object in base 10.
   */
  public String toString();

  /**
   * Returns a hash code for this `Integer`.
   * @return a hash code value for this object, equal to the primitive `int` value represented by this `Integer` object.
   */
  public int hashCode();

  /**
   * Returns a hash code for an `int` value; compatible with `Integer.hashCode()`.
   * @param value the value to hash
   * @return a hash code value for an `int` value.
   */
  public static int hashCode(int value);

  /**
   * Compares this object to the specified object.
   * @param obj the object to compare with.
   * @return `true` if the objects are the same; `false` otherwise.
   */
  public boolean equals(Object obj);

  /**
   * Determines the integer value of the system property with the specified name.
   * @param nm property name.
   * @return the `Integer` value of the property.
   */
  public static Integer getInteger(String nm);

  /**
   * Determines the integer value of the system property with the specified name.
   * @param nm property name.
   * @param val default value.
   * @return the `Integer` value of the property.
   */
  public static Integer getInteger(String nm, int val);

  /**
   * Returns the integer value of the system property with the specified name.
   * @param nm property name.
   * @param val default value.
   * @return the `Integer` value of the property.
   */
  public static Integer getInteger(String nm, Integer val);

  /**
   * Decodes a `String` into an `Integer`.
   * @param nm the `String` to decode.
   * @return an `Integer` object holding the `int` value represented by `nm`
   * @throws NumberFormatException if the `String` does not contain a parsable integer.
   */
  public static Integer decode(String nm);

  /**
   * Compares two `Integer` objects numerically.
   * @param anotherInteger the `Integer` to be compared.
   */
  public int compareTo(Integer anotherInteger);

  /**
   * Compares two `int` values numerically.
   * @param x the first `int` to compare
   * @param y the second `int` to compare
   * @return the value `0` if `x == y`; a value less than `0` if `x < y`; and a value greater than `0` if `x > y`
   */
  public static int compare(int x, int y);

  /**
   * Compares two `int` values numerically treating the values as unsigned.
   * @param x the first `int` to compare
   * @param y the second `int` to compare
   * @return the value `0` if `x == y`; a value less than `0` if `x < y` as unsigned values; and a value greater than `0` if `x > y` as unsigned values
   */
  public static int compareUnsigned(int x, int y);

  /**
   * Converts the argument to a `long` by an unsigned conversion.
   * @param x the value to convert to an unsigned `long`
   * @return the argument converted to `long` by an unsigned conversion
   */
  public static long toUnsignedLong(int x);

  /**
   * Returns the unsigned quotient of dividing the first argument by the second where each argument and the result is interpreted as an unsigned value.
   * @param dividend the value to be divided
   * @param divisor the value doing the dividing
   * @return the unsigned quotient of the first argument divided by the second argument
   * @throws ArithmeticException if the divisor is zero
   */
  public static int divideUnsigned(int dividend, int divisor);

  /**
   * Returns the unsigned remainder from dividing the first argument by the second where each argument and the result is interpreted as an unsigned value.
   * @param dividend the value to be divided
   * @param divisor the value doing the dividing
   * @return the unsigned remainder of the first argument divided by the second argument
   * @throws ArithmeticException if the divisor is zero
   */
  public static int remainderUnsigned(int dividend, int divisor);

  /**
   * The number of bits used to represent an `int` value in two's complement binary form.
   */
  public static final int SIZE;

  /**
   * The number of bytes used to represent an `int` value in two's complement binary form.
   */
  public static final int BYTES;

  /**
   * Returns an `int` value with at most a single one-bit, in the position of the highest-order ("leftmost") one-bit in the specified `int` value.
   * @param i the value whose highest one bit is to be computed
   * @return an `int` value with a single one-bit, in the position of the highest-order one-bit in the specified value, or zero if the specified value is itself equal to zero.
   */
  public static int highestOneBit(int i);

  /**
   * Returns an `int` value with at most a single one-bit, in the position of the lowest-order ("rightmost") one-bit in the specified `int` value.
   * @param i the value whose lowest one bit is to be computed
   * @return an `int` value with a single one-bit, in the position of the lowest-order one-bit in the specified value, or zero if the specified value is itself equal to zero.
   */
  public static int lowestOneBit(int i);

  /**
   * Returns the number of zero bits preceding the highest-order ("leftmost") one-bit in the two's complement binary representation of the specified `int` value.
   * @param i the value whose number of leading zeros is to be computed
   * @return the number of zero bits preceding the highest-order ("leftmost") one-bit in the two's complement binary representation of the specified `int` value, or 32 if the value is equal to zero.
   */
  public static int numberOfLeadingZeros(int i);

  /**
   * Returns the number of zero bits following the lowest-order ("rightmost") one-bit in the two's complement binary representation of the specified `int` value.
   * @param i the value whose number of trailing zeros is to be computed
   * @return the number of zero bits following the lowest-order ("rightmost") one-bit in the two's complement binary representation of the specified `int` value, or 32 if the value is equal to zero.
   */
  public static int numberOfTrailingZeros(int i);

  /**
   * Returns the number of one-bits in the two's complement binary representation of the specified `int` value.
   * @param i the value whose bits are to be counted
   * @return the number of one-bits in the two's complement binary representation of the specified `int` value.
   */
  public static int bitCount(int i);

  /**
   * Returns the value obtained by rotating the two's complement binary representation of the specified `int` value left by the specified number of bits.
   * @param i the value whose bits are to be rotated left
   * @param distance the number of bit positions to rotate left
   * @return the value obtained by rotating the two's complement binary representation of the specified `int` value left by the specified number of bits.
   */
  public static int rotateLeft(int i, int distance);

  /**
   * Returns the value obtained by rotating the two's complement binary representation of the specified `int` value right by the specified number of bits.
   * @param i the value whose bits are to be rotated right
   * @param distance the number of bit positions to rotate right
   * @return the value obtained by rotating the two's complement binary representation of the specified `int` value right by the specified number of bits.
   */
  public static int rotateRight(int i, int distance);

  /**
   * Returns the value obtained by reversing the order of the bits in the two's complement binary representation of the specified `int` value.
   * @param i the value to be reversed
   * @return the value obtained by reversing order of the bits in the specified `int` value.
   */
  public static int reverse(int i);

  /**
   * Returns the value obtained by compressing the bits of the specified `int` value, `i`, in accordance with the specified bit mask.
   * @param i the value whose bits are to be compressed
   * @param mask the bit mask
   * @return the compressed value
   */
  public static int compress(int i, int mask);

  /**
   * Returns the value obtained by expanding the bits of the specified `int` value, `i`, in accordance with the specified bit mask.
   * @param i the value whose bits are to be expanded
   * @param mask the bit mask
   * @return the expanded value
   */
  public static int expand(int i, int mask);

  /**
   * Returns the signum function of the specified `int` value.
   * @param i the value whose signum is to be computed
   * @return the signum function of the specified `int` value.
   */
  public static int signum(int i);

  /**
   * Returns the value obtained by reversing the order of the bytes in the two's complement representation of the specified `int` value.
   * @param i the value whose bytes are to be reversed
   * @return the value obtained by reversing the bytes in the specified `int` value.
   */
  public static int reverseBytes(int i);

  /**
   * Adds two integers together as per the + operator.
   * @param a the first operand
   * @param b the second operand
   * @return the sum of `a` and `b`
   */
  public static int sum(int a, int b);

  /**
   * Returns the greater of two `int` values as if by calling `Math.max`.
   * @param a the first operand
   * @param b the second operand
   * @return the greater of `a` and `b`
   */
  public static int max(int a, int b);

  /**
   * Returns the smaller of two `int` values as if by calling `Math.min`.
   * @param a the first operand
   * @param b the second operand
   * @return the smaller of `a` and `b`
   */
  public static int min(int a, int b);

  /**
   * Returns an `Optional` containing the nominal descriptor for this instance, which is the instance itself.
   * @return an `Optional` describing the `Integer` instance
   */
  public Optional<Integer> describeConstable();

  /**
   * Resolves this instance as a `ConstantDesc`, the result of which is the instance itself.
   * @param lookup ignored
   * @return the `Integer` instance
   */
  public Integer resolveConstantDesc(MethodHandles.Lookup lookup);
}
