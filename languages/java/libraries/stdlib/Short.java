/**
 * The `Short` class is the `wrapper class` for values of the primitive type `short`.
 */
public class Short extends Number, Comparable, Constable {

  /**
   * A constant holding the minimum value a `short` can have, -2^(15).
   */
  public static final short MIN_VALUE;

  /**
   * A constant holding the maximum value a `short` can have, 2^(15)-1.
   */
  public static final short MAX_VALUE;

  /**
   * The `Class` instance representing the primitive type `short`.
   */
  public static final Class<Short> TYPE;

  /**
   * Returns a new `String` object representing the specified `short`.
   * @param s the `short` to be converted
   * @return the string representation of the specified `short`
   */
  public static String toString(short s);

  /**
   * Parses the string argument as a signed `short` in the radix specified by the second argument.
   * @param s the `String` containing the `short` representation to be parsed
   * @param radix the radix to be used while parsing `s`
   * @return the `short` represented by the string argument in the specified radix.
   * @throws NumberFormatException If the `String` does not contain a parsable `short`.
   */
  public static short parseShort(String s, int radix);

  /**
   * Parses the string argument as a signed decimal `short`.
   * @param s a `String` containing the `short` representation to be parsed
   * @return the `short` value represented by the argument in decimal.
   * @throws NumberFormatException If the string does not contain a parsable `short`.
   */
  public static short parseShort(String s);

  /**
   * Returns a `Short` object holding the value extracted from the specified `String` when parsed with the radix given by the second argument.
   * @param s the string to be parsed
   * @param radix the radix to be used in interpreting `s`
   * @return a `Short` object holding the value represented by the string argument in the specified radix.
   * @throws NumberFormatException If the `String` does not contain a parsable `short`.
   */
  public static Short valueOf(String s, int radix);

  /**
   * Returns a `Short` object holding the value given by the specified `String`.
   * @param s the string to be parsed
   * @return a `Short` object holding the value represented by the string argument
   * @throws NumberFormatException If the `String` does not contain a parsable `short`.
   */
  public static Short valueOf(String s);

  /**
   * Returns an `Optional` containing the nominal descriptor for this instance.
   * @return an `Optional` describing the `Short` instance
   */
  public Optional<DynamicConstantDesc<Short>> describeConstable();

  /**
   * Returns a `Short` instance representing the specified `short` value.
   * @param s a short value.
   * @return a `Short` instance representing `s`.
   */
  public static Short valueOf(short s);

  /**
   * Decodes a `String` into a `Short`.
   * @param nm the `String` to decode.
   * @return a `Short` object holding the `short` value represented by `nm`
   * @throws NumberFormatException if the `String` does not contain a parsable `short`.
   */
  public static Short decode(String nm);

  /**
   * Constructs a newly allocated `Short` object that represents the specified `short` value.
   * @param value the value to be represented by the `Short`.
   */
  public Short(short value);

  /**
   * Constructs a newly allocated `Short` object that represents the `short` value indicated by the `String` parameter.
   * @param s the `String` to be converted to a `Short`
   * @throws NumberFormatException If the `String` does not contain a parsable `short`.
   */
  public Short(String s);

  /**
   * Returns the value of this `Short` as a `byte` after a narrowing primitive conversion.
   */
  public byte byteValue();

  /**
   * Returns the value of this `Short` as a `short`.
   */
  public short shortValue();

  /**
   * Returns the value of this `Short` as an `int` after a widening primitive conversion.
   */
  public int intValue();

  /**
   * Returns the value of this `Short` as a `long` after a widening primitive conversion.
   */
  public long longValue();

  /**
   * Returns the value of this `Short` as a `float` after a widening primitive conversion.
   */
  public float floatValue();

  /**
   * Returns the value of this `Short` as a `double` after a widening primitive conversion.
   */
  public double doubleValue();

  /**
   * Returns a `String` object representing this `Short`'s value.
   * @return a string representation of the value of this object in base 10.
   */
  public String toString();

  /**
   * Returns a hash code for this `Short`; equal to the result of invoking `intValue()`.
   * @return a hash code value for this `Short`
   */
  public int hashCode();

  /**
   * Returns a hash code for a `short` value; compatible with `Short.hashCode()`.
   * @param value the value to hash
   * @return a hash code value for a `short` value.
   */
  public static int hashCode(short value);

  /**
   * Compares this object to the specified object.
   * @param obj the object to compare with
   * @return `true` if the objects are the same; `false` otherwise.
   */
  public boolean equals(Object obj);

  /**
   * Compares two `Short` objects numerically.
   * @param anotherShort the `Short` to be compared.
   */
  public int compareTo(Short anotherShort);

  /**
   * Compares two `short` values numerically.
   * @param x the first `short` to compare
   * @param y the second `short` to compare
   * @return the value `0` if `x == y`; a value less than `0` if `x < y`; and a value greater than `0` if `x > y`
   */
  public static int compare(short x, short y);

  /**
   * Compares two `short` values numerically treating the values as unsigned.
   * @param x the first `short` to compare
   * @param y the second `short` to compare
   * @return the value `0` if `x == y`; a value less than `0` if `x < y` as unsigned values; and a value greater than `0` if `x > y` as unsigned values
   */
  public static int compareUnsigned(short x, short y);

  /**
   * The number of bits used to represent a `short` value in two's complement binary form.
   */
  public static final int SIZE;

  /**
   * The number of bytes used to represent a `short` value in two's complement binary form.
   */
  public static final int BYTES;

  /**
   * Returns the value obtained by reversing the order of the bytes in the two's complement representation of the specified `short` value.
   * @param i the value whose bytes are to be reversed
   * @return the value obtained by reversing (or, equivalently, swapping) the bytes in the specified `short` value.
   */
  public static short reverseBytes(short i);

  /**
   * Converts the argument to an `int` by an unsigned conversion.
   * @param x the value to convert to an unsigned `int`
   * @return the argument converted to `int` by an unsigned conversion
   */
  public static int toUnsignedInt(short x);

  /**
   * Converts the argument to a `long` by an unsigned conversion.
   * @param x the value to convert to an unsigned `long`
   * @return the argument converted to `long` by an unsigned conversion
   */
  public static long toUnsignedLong(short x);
}
