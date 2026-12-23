import java.util.HexFormat;

/**
 * `HexFormat` converts between bytes and chars and hex-encoded strings which may include additional formatting markup such as prefixes, suffixes, and delimiters.
 */
public class HexFormat {

  /**
   * Returns a hexadecimal formatter with no delimiter and lowercase characters.
   * @return a hexadecimal formatter with no delimiter and lowercase characters
   */
  public static HexFormat of();

  /**
   * Returns a hexadecimal formatter with the delimiter and lowercase characters.
   * @param delimiter a delimiter, non-null, may be empty
   * @return a `HexFormat` with the delimiter and lowercase characters
   */
  public static HexFormat ofDelimiter(String delimiter);

  /**
   * Returns a copy of this `HexFormat` with the delimiter.
   * @param delimiter the delimiter, non-null, may be empty
   * @return a copy of this `HexFormat` with the delimiter
   */
  public HexFormat withDelimiter(String delimiter);

  /**
   * Returns a copy of this `HexFormat` with the prefix.
   * @param prefix a prefix, non-null, may be empty
   * @return a copy of this `HexFormat` with the prefix
   */
  public HexFormat withPrefix(String prefix);

  /**
   * Returns a copy of this `HexFormat` with the suffix.
   * @param suffix a suffix, non-null, may be empty
   * @return a copy of this `HexFormat` with the suffix
   */
  public HexFormat withSuffix(String suffix);

  /**
   * Returns a copy of this `HexFormat` to use uppercase hexadecimal characters.
   * @return a copy of this `HexFormat` with uppercase hexadecimal characters
   */
  public HexFormat withUpperCase();

  /**
   * Returns a copy of this `HexFormat` to use lowercase hexadecimal characters.
   * @return a copy of this `HexFormat` with lowercase hexadecimal characters
   */
  public HexFormat withLowerCase();

  /**
   * Returns the delimiter between hexadecimal values in formatted hexadecimal strings.
   * @return the delimiter, non-null, may be empty `""`
   */
  public String delimiter();

  /**
   * Returns the prefix used for each hexadecimal value in formatted hexadecimal strings.
   * @return the prefix, non-null, may be empty `""`
   */
  public String prefix();

  /**
   * Returns the suffix used for each hexadecimal value in formatted hexadecimal strings.
   * @return the suffix, non-null, may be empty `""`
   */
  public String suffix();

  /**
   * Returns `true` if the hexadecimal digits are uppercase, otherwise `false`.
   * @return `true` if the hexadecimal digits are uppercase, otherwise `false`
   */
  public boolean isUpperCase();

  /**
   * Returns a hexadecimal string formatted from a byte array.
   * @param bytes a non-null array of bytes
   * @return a string hexadecimal formatting of the byte array
   */
  public String formatHex(byte[] bytes);

  /**
   * Returns a hexadecimal string formatted from a byte array range.
   * @param bytes a non-null array of bytes
   * @param fromIndex the initial index of the range, inclusive
   * @param toIndex the final index of the range, exclusive
   * @return a string hexadecimal formatting each byte of the array range
   * @throws IndexOutOfBoundsException if the array range is out of bounds
   */
  public String formatHex(byte[] bytes, int fromIndex, int toIndex);

  /**
   * Appends formatted hexadecimal strings from a byte array to the `Appendable`.
   * @param out an `Appendable`, non-null
   * @param bytes a byte array
   * @return the `Appendable`
   * @throws UncheckedIOException if an I/O exception occurs appending to the output
   */
  public A formatHex(A out, byte[] bytes);

  /**
   * Appends formatted hexadecimal strings from a byte array range to the `Appendable`.
   * @param out an `Appendable`, non-null
   * @param bytes a byte array, non-null
   * @param fromIndex the initial index of the range, inclusive
   * @param toIndex the final index of the range, exclusive.
   * @return the `Appendable`
   * @throws IndexOutOfBoundsException if the array range is out of bounds
   * @throws UncheckedIOException if an I/O exception occurs appending to the output
   */
  public A formatHex(A out, byte[] bytes, int fromIndex, int toIndex);

  /**
   * Returns a byte array containing hexadecimal values parsed from the string.
   * @param string a string containing the byte values with prefix, hexadecimal digits, suffix, and delimiters
   * @return a byte array with the values parsed from the string
   * @throws IllegalArgumentException if the prefix or suffix is not present for each byte value, the byte values are not hexadecimal characters, or if the delimiter is not present after all but the last byte value
   */
  public byte[] parseHex(CharSequence string);

  /**
   * Returns a byte array containing hexadecimal values parsed from a range of the string.
   * @param string a string range containing hexadecimal digits, delimiters, prefix, and suffix.
   * @param fromIndex the initial index of the range, inclusive
   * @param toIndex the final index of the range, exclusive.
   * @return a byte array with the values parsed from the string range
   * @throws IllegalArgumentException if the prefix or suffix is not present for each byte value, the byte values are not hexadecimal characters, or if the delimiter is not present after all but the last byte value
   * @throws IndexOutOfBoundsException if the string range is out of bounds
   */
  public byte[] parseHex(CharSequence string, int fromIndex, int toIndex);

  /**
   * Returns a byte array containing hexadecimal values parsed from a range of the character array.
   * @param chars a character array range containing an even number of hexadecimal digits, delimiters, prefix, and suffix.
   * @param fromIndex the initial index of the range, inclusive
   * @param toIndex the final index of the range, exclusive.
   * @return a byte array with the values parsed from the character array range
   * @throws IllegalArgumentException if the prefix or suffix is not present for each byte value, the byte values are not hexadecimal characters, or if the delimiter is not present after all but the last byte value
   * @throws IndexOutOfBoundsException if the character array range is out of bounds
   */
  public byte[] parseHex(char[] chars, int fromIndex, int toIndex);

  /**
   * Returns the hexadecimal character for the low 4 bits of the value considering it to be a byte.
   * @param value a value, only the low 4 bits `0-3` of the value are used
   * @return the hexadecimal character for the low 4 bits `0-3` of the value
   */
  public char toLowHexDigit(int value);

  /**
   * Returns the hexadecimal character for the high 4 bits of the value considering it to be a byte.
   * @param value a value, only bits `4-7` of the value are used
   * @return the hexadecimal character for the bits `4-7` of the value
   */
  public char toHighHexDigit(int value);

  /**
   * Appends two hexadecimal characters for the byte value to the `Appendable`.
   * @param out an `Appendable`, non-null
   * @param value a byte value
   * @return the `Appendable`
   * @throws UncheckedIOException if an I/O exception occurs appending to the output
   */
  public A toHexDigits(A out, byte value);

  /**
   * Returns the two hexadecimal characters for the `byte` value.
   * @param value a byte value
   * @return the two hexadecimal characters for the byte value
   */
  public String toHexDigits(byte value);

  /**
   * Returns the four hexadecimal characters for the `char` value.
   * @param value a `char` value
   * @return the four hexadecimal characters for the `char` value
   */
  public String toHexDigits(char value);

  /**
   * Returns the four hexadecimal characters for the `short` value.
   * @param value a `short` value
   * @return the four hexadecimal characters for the `short` value
   */
  public String toHexDigits(short value);

  /**
   * Returns the eight hexadecimal characters for the `int` value.
   * @param value an `int` value
   * @return the eight hexadecimal characters for the `int` value
   */
  public String toHexDigits(int value);

  /**
   * Returns the sixteen hexadecimal characters for the `long` value.
   * @param value a `long` value
   * @return the sixteen hexadecimal characters for the `long` value
   */
  public String toHexDigits(long value);

  /**
   * Returns up to sixteen hexadecimal characters for the `long` value.
   * @param value a `long` value
   * @param digits the number of hexadecimal digits to return, 0 to 16
   * @return the hexadecimal characters for the `long` value
   * @throws IllegalArgumentException if `digits` is negative or greater than 16
   */
  public String toHexDigits(long value, int digits);

  /**
   * Returns `true` if the character is a valid hexadecimal character or codepoint.
   * @param ch a codepoint
   * @return `true` if the character is valid a hexadecimal character, otherwise `false`
   */
  public static boolean isHexDigit(int ch);

  /**
   * Returns the value for the hexadecimal character or codepoint.
   * @param ch a character or codepoint
   * @return the value `0-15`
   * @throws NumberFormatException if the codepoint is not a hexadecimal character
   */
  public static int fromHexDigit(int ch);

  /**
   * Returns the `int` value parsed from a string of up to eight hexadecimal characters.
   * @param string a CharSequence containing up to eight hexadecimal characters
   * @return the value parsed from the string
   * @throws IllegalArgumentException if the string length is greater than eight (8) or if any of the characters is not a hexadecimal character
   */
  public static int fromHexDigits(CharSequence string);

  /**
   * Returns the `int` value parsed from a string range of up to eight hexadecimal characters.
   * @param string a CharSequence containing the characters
   * @param fromIndex the initial index of the range, inclusive
   * @param toIndex the final index of the range, exclusive.
   * @return the value parsed from the string range
   * @throws IndexOutOfBoundsException if the range is out of bounds for the `CharSequence`
   * @throws IllegalArgumentException if length of the range is greater than eight (8) or if any of the characters is not a hexadecimal character
   */
  public static int fromHexDigits(CharSequence string, int fromIndex, int toIndex);

  /**
   * Returns the long value parsed from a string of up to sixteen hexadecimal characters.
   * @param string a CharSequence containing up to sixteen hexadecimal characters
   * @return the value parsed from the string
   * @throws IllegalArgumentException if the string length is greater than sixteen (16) or if any of the characters is not a hexadecimal character
   */
  public static long fromHexDigitsToLong(CharSequence string);

  /**
   * Returns the long value parsed from a string range of up to sixteen hexadecimal characters.
   * @param string a CharSequence containing the characters
   * @param fromIndex the initial index of the range, inclusive
   * @param toIndex the final index of the range, exclusive.
   * @return the value parsed from the string range
   * @throws IndexOutOfBoundsException if the range is out of bounds for the `CharSequence`
   * @throws IllegalArgumentException if the length of the range is greater than sixteen (16) or if any of the characters is not a hexadecimal character
   */
  public static long fromHexDigitsToLong(CharSequence string, int fromIndex, int toIndex);

  /**
   * Returns `true` if the other object is a `HexFormat` with the same parameters.
   * @param o an object, may be null
   * @return `true` if the other object is a `HexFormat` and the parameters uppercase, delimiter, prefix, and suffix are equal; otherwise `false`
   */
  public boolean equals(Object o);

  /**
   * Returns a hashcode for this `HexFormat`.
   * @return a hashcode for this `HexFormat`
   */
  public int hashCode();

  /**
   * Returns a description of the formatter parameters for uppercase, delimiter, prefix, and suffix.
   * @return a description of this `HexFormat`
   */
  public String toString();
}
