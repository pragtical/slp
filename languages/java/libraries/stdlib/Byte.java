/**
 * The `Byte` class is the `wrapper class` for values of the primitive type `byte`.
 */
public class Byte extends Number, Comparable, Constable {

  /**
   * A constant holding the minimum value a `byte` can have, -2^(7).
   */
  public static final byte MIN_VALUE;

  /**
   * A constant holding the maximum value a `byte` can have, 2^(7)-1.
   */
  public static final byte MAX_VALUE;

  /**
   * The `Class` instance representing the primitive type `byte`.
   */
  public static final Class<Byte> TYPE;

  /**
   * Returns a new `String` object representing the specified `byte`.
   * @param b the `byte` to be converted
   * @return the string representation of the specified `byte`
   */
  public static String toString(byte b);

  /**
   * Returns an `Optional` containing the nominal descriptor for this instance.
   * @return an `Optional` describing the `Byte` instance
   */
  public Optional<DynamicConstantDesc<Byte>> describeConstable();

  /**
   * Returns a `Byte` instance representing the specified `byte` value.
   * @param b a byte value.
   * @return a `Byte` instance representing `b`.
   */
  public static Byte valueOf(byte b);

  /**
   * Parses the string argument as a signed `byte` in the radix specified by the second argument.
   * @param s the `String` containing the `byte` representation to be parsed
   * @param radix the radix to be used while parsing `s`
   * @return the `byte` value represented by the string argument in the specified radix
   * @throws NumberFormatException If the string does not contain a parsable `byte`.
   */
  public static byte parseByte(String s, int radix);

  /**
   * Parses the string argument as a signed decimal `byte`.
   * @param s a `String` containing the `byte` representation to be parsed
   * @return the `byte` value represented by the argument in decimal
   * @throws NumberFormatException if the string does not contain a parsable `byte`.
   */
  public static byte parseByte(String s);

  /**
   * Returns a `Byte` object holding the value extracted from the specified `String` when parsed with the radix given by the second argument.
   * @param s the string to be parsed
   * @param radix the radix to be used in interpreting `s`
   * @return a `Byte` object holding the value represented by the string argument in the specified radix.
   * @throws NumberFormatException If the `String` does not contain a parsable `byte`.
   */
  public static Byte valueOf(String s, int radix);

  /**
   * Returns a `Byte` object holding the value given by the specified `String`.
   * @param s the string to be parsed
   * @return a `Byte` object holding the value represented by the string argument
   * @throws NumberFormatException If the `String` does not contain a parsable `byte`.
   */
  public static Byte valueOf(String s);

  /**
   * Decodes a `String` into a `Byte`.
   * @param nm the `String` to decode.
   * @return a `Byte` object holding the `byte` value represented by `nm`
   * @throws NumberFormatException if the `String` does not contain a parsable `byte`.
   */
  public static Byte decode(String nm);

  /**
   * Constructs a newly allocated `Byte` object that represents the specified `byte` value.
   * @param value the value to be represented by the `Byte`.
   */
  public Byte(byte value);

  /**
   * Constructs a newly allocated `Byte` object that represents the `byte` value indicated by the `String` parameter.
   * @param s the `String` to be converted to a `Byte`
   * @throws NumberFormatException if the `String` does not contain a parsable `byte`.
   */
  public Byte(String s);

  /**
   * Returns the value of this `Byte` as a `byte`.
   */
  public byte byteValue();

  /**
   * Returns the value of this `Byte` as a `short` after a widening primitive conversion.
   */
  public short shortValue();

  /**
   * Returns the value of this `Byte` as an `int` after a widening primitive conversion.
   */
  public int intValue();

  /**
   * Returns the value of this `Byte` as a `long` after a widening primitive conversion.
   */
  public long longValue();

  /**
   * Returns the value of this `Byte` as a `float` after a widening primitive conversion.
   */
  public float floatValue();

  /**
   * Returns the value of this `Byte` as a `double` after a widening primitive conversion.
   */
  public double doubleValue();

  /**
   * Returns a `String` object representing this `Byte`'s value.
   * @return a string representation of the value of this object in base 10.
   */
  public String toString();

  /**
   * Returns a hash code for this `Byte`; equal to the result of invoking `intValue()`.
   * @return a hash code value for this `Byte`
   */
  public int hashCode();

  /**
   * Returns a hash code for a `byte` value; compatible with `Byte.hashCode()`.
   * @param value the value to hash
   * @return a hash code value for a `byte` value.
   */
  public static int hashCode(byte value);

  /**
   * Compares this object to the specified object.
   * @param obj the object to compare with
   * @return `true` if the objects are the same; `false` otherwise.
   */
  public boolean equals(Object obj);

  /**
   * Compares two `Byte` objects numerically.
   * @param anotherByte the `Byte` to be compared.
   */
  public int compareTo(Byte anotherByte);

  /**
   * Compares two `byte` values numerically.
   * @param x the first `byte` to compare
   * @param y the second `byte` to compare
   * @return the value `0` if `x == y`; a value less than `0` if `x < y`; and a value greater than `0` if `x > y`
   */
  public static int compare(byte x, byte y);

  /**
   * Compares two `byte` values numerically treating the values as unsigned.
   * @param x the first `byte` to compare
   * @param y the second `byte` to compare
   * @return the value `0` if `x == y`; a value less than `0` if `x < y` as unsigned values; and a value greater than `0` if `x > y` as unsigned values
   */
  public static int compareUnsigned(byte x, byte y);

  /**
   * Converts the argument to an `int` by an unsigned conversion.
   * @param x the value to convert to an unsigned `int`
   * @return the argument converted to `int` by an unsigned conversion
   */
  public static int toUnsignedInt(byte x);

  /**
   * Converts the argument to a `long` by an unsigned conversion.
   * @param x the value to convert to an unsigned `long`
   * @return the argument converted to `long` by an unsigned conversion
   */
  public static long toUnsignedLong(byte x);

  /**
   * The number of bits used to represent a `byte` value in two's complement binary form.
   */
  public static final int SIZE;

  /**
   * The number of bytes used to represent a `byte` value in two's complement binary form.
   */
  public static final int BYTES;
}
