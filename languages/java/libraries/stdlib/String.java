/**
 * The `String` class represents character strings.
 */
public class String extends Serializable, Comparable, CharSequence, Constable, ConstantDesc {

  /**
   * Initializes a newly created `String` object so that it represents an empty character sequence.
   */
  public String();

  /**
   * Initializes a newly created `String` object so that it represents the same sequence of characters as the argument; in other words, the newly created string is a copy of the argument string.
   * @param original A `String`
   */
  public String(String original);

  /**
   * Allocates a new `String` so that it represents the sequence of characters currently contained in the character array argument.
   * @param value The initial value of the string
   */
  public String(char[] value);

  /**
   * Allocates a new `String` that contains characters from a subarray of the character array argument.
   * @param value Array that is the source of characters
   * @param offset The initial offset
   * @param count The length
   * @throws IndexOutOfBoundsException If `offset` is negative, `count` is negative, or `offset` is greater than `value.length - count`
   */
  public String(char[] value, int offset, int count);

  /**
   * Allocates a new `String` that contains characters from a subarray of the Unicode code point array argument.
   * @param codePoints Array that is the source of Unicode code points
   * @param offset The initial offset
   * @param count The length
   * @throws IllegalArgumentException If any invalid Unicode code point is found in `codePoints`
   * @throws IndexOutOfBoundsException If `offset` is negative, `count` is negative, or `offset` is greater than `codePoints.length - count`
   */
  public String(int[] codePoints, int offset, int count);

  /**
   * Allocates a new `String` constructed from a subarray of an array of 8-bit integer values.
   * @param ascii The bytes to be converted to characters
   * @param hibyte The top 8 bits of each 16-bit Unicode code unit
   * @param offset The initial offset
   * @param count The length
   * @throws IndexOutOfBoundsException If `offset` is negative, `count` is negative, or `offset` is greater than `ascii.length - count`
   */
  public String(byte[] ascii, int hibyte, int offset, int count);

  /**
   * Allocates a new `String` containing characters constructed from an array of 8-bit integer values.
   * @param ascii The bytes to be converted to characters
   * @param hibyte The top 8 bits of each 16-bit Unicode code unit
   */
  public String(byte[] ascii, int hibyte);

  /**
   * Constructs a new `String` by decoding the specified subarray of bytes using the specified charset.
   * @param bytes The bytes to be decoded into characters
   * @param offset The index of the first byte to decode
   * @param length The number of bytes to decode
   * @param charsetName The name of a supported `charset`
   * @throws UnsupportedEncodingException If the named charset is not supported
   * @throws IndexOutOfBoundsException If `offset` is negative, `length` is negative, or `offset` is greater than `bytes.length - length`
   */
  public String(byte[] bytes, int offset, int length, String charsetName);

  /**
   * Constructs a new `String` by decoding the specified subarray of bytes using the specified `charset`.
   * @param bytes The bytes to be decoded into characters
   * @param offset The index of the first byte to decode
   * @param length The number of bytes to decode
   * @param charset The `charset` to be used to decode the `bytes`
   * @throws IndexOutOfBoundsException If `offset` is negative, `length` is negative, or `offset` is greater than `bytes.length - length`
   */
  public String(byte[] bytes, int offset, int length, Charset charset);

  /**
   * Constructs a new `String` by decoding the specified array of bytes using the specified `charset`.
   * @param bytes The bytes to be decoded into characters
   * @param charsetName The name of a supported `charset`
   * @throws UnsupportedEncodingException If the named charset is not supported
   */
  public String(byte[] bytes, String charsetName);

  /**
   * Constructs a new `String` by decoding the specified array of bytes using the specified `charset`.
   * @param bytes The bytes to be decoded into characters
   * @param charset The `charset` to be used to decode the `bytes`
   */
  public String(byte[] bytes, Charset charset);

  /**
   * Constructs a new `String` by decoding the specified subarray of bytes using the `default charset`.
   * @param bytes The bytes to be decoded into characters
   * @param offset The index of the first byte to decode
   * @param length The number of bytes to decode
   * @throws IndexOutOfBoundsException If `offset` is negative, `length` is negative, or `offset` is greater than `bytes.length - length`
   */
  public String(byte[] bytes, int offset, int length);

  /**
   * Constructs a new `String` by decoding the specified array of bytes using the `default charset`.
   * @param bytes The bytes to be decoded into characters
   */
  public String(byte[] bytes);

  /**
   * Allocates a new string that contains the sequence of characters currently contained in the string buffer argument.
   * @param buffer A `StringBuffer`
   */
  public String(StringBuffer buffer);

  /**
   * Allocates a new string that contains the sequence of characters currently contained in the string builder argument.
   * @param builder A `StringBuilder`
   */
  public String(StringBuilder builder);

  /**
   * Returns the length of this string.
   * @return the length of the sequence of characters represented by this object.
   */
  public int length();

  /**
   * Returns `true` if, and only if, `#length()` is `0`.
   * @return `true` if `#length()` is `0`, otherwise `false`
   */
  public boolean isEmpty();

  /**
   * Returns the `char` value at the specified index.
   * @param index the index of the `char` value.
   * @return the `char` value at the specified index of this string. The first `char` value is at index `0`.
   * @throws IndexOutOfBoundsException if the `index` argument is negative or not less than the length of this string.
   */
  public char charAt(int index);

  /**
   * Returns the character (Unicode code point) at the specified index.
   * @param index the index to the `char` values
   * @return the code point value of the character at the `index`
   * @throws IndexOutOfBoundsException if the `index` argument is negative or not less than the length of this string.
   */
  public int codePointAt(int index);

  /**
   * Returns the character (Unicode code point) before the specified index.
   * @param index the index following the code point that should be returned
   * @return the Unicode code point value before the given index.
   * @throws IndexOutOfBoundsException if the `index` argument is less than 1 or greater than the length of this string.
   */
  public int codePointBefore(int index);

  /**
   * Returns the number of Unicode code points in the specified text range of this `String`.
   * @param beginIndex the index to the first `char` of the text range.
   * @param endIndex the index after the last `char` of the text range.
   * @return the number of Unicode code points in the specified text range
   * @throws IndexOutOfBoundsException if the `beginIndex` is negative, or `endIndex` is larger than the length of this `String`, or `beginIndex` is larger than `endIndex`.
   */
  public int codePointCount(int beginIndex, int endIndex);

  /**
   * Returns the index within this `String` that is offset from the given `index` by `codePointOffset` code points.
   * @param index the index to be offset
   * @param codePointOffset the offset in code points
   * @return the index within this `String`
   */
  public int offsetByCodePoints(int index, int codePointOffset);

  /**
   * {@inheritDoc CharSequence}
   * @param srcBegin {@inheritDoc CharSequence}
   * @param srcEnd {@inheritDoc CharSequence}
   * @param dst {@inheritDoc CharSequence}
   * @param dstBegin {@inheritDoc CharSequence}
   * @throws IndexOutOfBoundsException {@inheritDoc CharSequence}
   */
  public void getChars(int srcBegin, int srcEnd, char[] dst, int dstBegin);

  /**
   * Copies characters from this string into the destination byte array.
   * @param srcBegin Index of the first character in the string to copy
   * @param srcEnd Index after the last character in the string to copy
   * @param dst The destination array
   * @param dstBegin The start offset in the destination array
   * @throws IndexOutOfBoundsException If any of the following is true: `srcBegin` is negative `srcBegin` is greater than `srcEnd` `srcEnd` is greater than the length of this String `dstBegin` is negative `dstBegin+(srcEnd-srcBegin)` is larger than `dst.length`
   */
  public void getBytes(int srcBegin, int srcEnd, byte[] dst, int dstBegin);

  /**
   * Encodes this `String` into a sequence of bytes using the named charset, storing the result into a new byte array.
   * @param charsetName The name of a supported `charset`
   * @return The resultant byte array
   * @throws UnsupportedEncodingException If the named charset is not supported
   */
  public byte[] getBytes(String charsetName);

  /**
   * Encodes this `String` into a sequence of bytes using the given `charset`, storing the result into a new byte array.
   * @param charset The `java.nio.charset.Charset` to be used to encode the `String`
   * @return The resultant byte array
   */
  public byte[] getBytes(Charset charset);

  /**
   * Encodes this `String` into a sequence of bytes using the `default charset`, storing the result into a new byte array.
   * @return The resultant byte array
   */
  public byte[] getBytes();

  /**
   * Returns the length in bytes of this `String` encoded with the given `Charset`.
   * @param cs The `Charset` used to the compute the length
   */
  public int encodedLength(Charset cs);

  /**
   * Compares this string to the specified object.
   * @param anObject The object to compare this `String` against
   * @return `true` if the given object represents a `String` equivalent to this string, `false` otherwise
   */
  public boolean equals(Object anObject);

  /**
   * Compares this string to the specified `StringBuffer`.
   * @param sb The `StringBuffer` to compare this `String` against
   * @return `true` if this `String` represents the same sequence of characters as the specified `StringBuffer`, `false` otherwise
   */
  public boolean contentEquals(StringBuffer sb);

  /**
   * Compares this string to the specified `CharSequence`.
   * @param cs The sequence to compare this `String` against
   * @return `true` if this `String` represents the same sequence of char values as the specified sequence, `false` otherwise
   */
  public boolean contentEquals(CharSequence cs);

  /**
   * Compares this `String` to another `String`, ignoring case considerations.
   * @param anotherString The `String` to compare this `String` against
   * @return `true` if the argument is not `null` and it represents an equivalent `String` ignoring case; `false` otherwise
   */
  public boolean equalsIgnoreCase(String anotherString);

  /**
   * Compares this `String` to another `String` for equality, using "Unicode case folding".
   * @param anotherString The `String` to compare this `String` against
   * @return `true` if the given object is not `null` and represents the same sequence of characters as this string under Unicode case folding; `false` otherwise.
   */
  public boolean equalsFoldCase(String anotherString);

  /**
   * Compares two strings lexicographically.
   * @param anotherString the `String` to be compared.
   * @return the value `0` if the argument string is equal to this string; a value less than `0` if this string is lexicographically less than the string argument; and a value greater than `0` if this string is lexicographically greater than the string argument.
   */
  public int compareTo(String anotherString);

  /**
   * A Comparator that orders `String` objects as by `compareToIgnoreCase`.
   */
  public static final Comparator<String> CASE_INSENSITIVE_ORDER;

  /**
   * Compares two strings lexicographically, ignoring case differences.
   * @param str the `String` to be compared.
   * @return a negative integer, zero, or a positive integer as the specified String is greater than, equal to, or less than this String, ignoring case considerations.
   */
  public int compareToIgnoreCase(String str);

  /**
   * A Comparator that orders `String` objects as by `compareToFoldCase()`.
   */
  public static final Comparator<String> UNICODE_CASEFOLD_ORDER;

  /**
   * Compares two strings lexicographically using "Unicode case folding".
   * @param str the `String` to be compared.
   * @return a negative integer, zero, or a positive integer as the specified String is greater than, equal to, or less than this String, ignoring case considerations by case folding.
   */
  public int compareToFoldCase(String str);

  /**
   * Tests if two string regions are equal.
   * @param toffset the starting offset of the subregion in this string.
   * @param other the string argument.
   * @param ooffset the starting offset of the subregion in the string argument.
   * @param len the number of characters to compare.
   * @return `true` if the specified subregion of this string exactly matches the specified subregion of the string argument; `false` otherwise.
   */
  public boolean regionMatches(int toffset, String other, int ooffset, int len);

  /**
   * Tests if two string regions are equal.
   * @param ignoreCase if `true`, ignore case when comparing characters.
   * @param toffset the starting offset of the subregion in this string.
   * @param other the string argument.
   * @param ooffset the starting offset of the subregion in the string argument.
   * @param len the number of characters (Unicode code units - 16bit `char` value) to compare.
   * @return `true` if the specified subregion of this string matches the specified subregion of the string argument; `false` otherwise. Whether the matching is exact or case insensitive depends on the `ignoreCase` argument.
   */
  public boolean regionMatches(boolean ignoreCase, int toffset, String other, int ooffset, int len);

  /**
   * Tests if the substring of this string beginning at the specified index starts with the specified prefix.
   * @param prefix the prefix.
   * @param toffset where to begin looking in this string.
   */
  public boolean startsWith(String prefix, int toffset);

  /**
   * Tests if this string starts with the specified prefix.
   * @param prefix the prefix.
   */
  public boolean startsWith(String prefix);

  /**
   * Tests if this string ends with the specified suffix.
   * @param suffix the suffix.
   */
  public boolean endsWith(String suffix);

  /**
   * Returns a hash code for this string.
   * @return a hash code value for this object.
   */
  public int hashCode();

  /**
   * Returns the index within this string of the first occurrence of the specified character.
   * @param ch a character (Unicode code point).
   * @return the index of the first occurrence of the character in the character sequence represented by this object, or `-1` if the character does not occur.
   */
  public int indexOf(int ch);

  /**
   * Returns the index within this string of the first occurrence of the specified character, starting the search at the specified index.
   * @param ch a character (Unicode code point).
   * @param fromIndex the index to start the search from.
   * @return the index of the first occurrence of the character in the character sequence represented by this object that is greater than or equal to `fromIndex`, or `-1` if the character does not occur.
   */
  public int indexOf(int ch, int fromIndex);

  /**
   * Returns the index within this string of the first occurrence of the specified character, starting the search at `beginIndex` and stopping before `endIndex`.
   * @param ch a character (Unicode code point).
   * @param beginIndex the index to start the search from (included).
   * @param endIndex the index to stop the search at (excluded).
   * @return the index of the first occurrence of the character in the character sequence represented by this object that is greater than or equal to `beginIndex` and less than `endIndex`, or `-1` if the character does not occur.
   * @throws StringIndexOutOfBoundsException if `beginIndex` is negative, or `endIndex` is larger than the length of this `String` object, or `beginIndex` is larger than `endIndex`.
   */
  public int indexOf(int ch, int beginIndex, int endIndex);

  /**
   * Returns the index within this string of the last occurrence of the specified character.
   * @param ch a character (Unicode code point).
   * @return the index of the last occurrence of the character in the character sequence represented by this object, or `-1` if the character does not occur.
   */
  public int lastIndexOf(int ch);

  /**
   * Returns the index within this string of the last occurrence of the specified character, searching backward starting at the specified index.
   * @param ch a character (Unicode code point).
   * @return the index of the last occurrence of the character in the character sequence represented by this object that is less than or equal to `fromIndex`, or `-1` if the character does not occur before that point.
   */
  public int lastIndexOf(int ch, int fromIndex);

  /**
   * Returns the index within this string of the first occurrence of the specified substring.
   * @param str the substring to search for.
   * @return the index of the first occurrence of the specified substring, or `-1` if there is no such occurrence.
   */
  public int indexOf(String str);

  /**
   * Returns the index within this string of the first occurrence of the specified substring, starting at the specified index.
   * @param str the substring to search for.
   * @param fromIndex the index from which to start the search.
   * @return the index of the first occurrence of the specified substring, starting at the specified index, or `-1` if there is no such occurrence.
   */
  public int indexOf(String str, int fromIndex);

  /**
   * Returns the index of the first occurrence of the specified substring within the specified index range of `this` string.
   * @param str the substring to search for.
   * @param beginIndex the index to start the search from (included).
   * @param endIndex the index to stop the search at (excluded).
   * @return the index of the first occurrence of the specified substring within the specified index range, or `-1` if there is no such occurrence.
   * @throws StringIndexOutOfBoundsException if `beginIndex` is negative, or `endIndex` is larger than the length of this `String` object, or `beginIndex` is larger than `endIndex`.
   */
  public int indexOf(String str, int beginIndex, int endIndex);

  /**
   * Returns the index within this string of the last occurrence of the specified substring.
   * @param str the substring to search for.
   * @return the index of the last occurrence of the specified substring, or `-1` if there is no such occurrence.
   */
  public int lastIndexOf(String str);

  /**
   * Returns the index within this string of the last occurrence of the specified substring, searching backward starting at the specified index.
   * @param str the substring to search for.
   * @param fromIndex the index to start the search from.
   * @return the index of the last occurrence of the specified substring, searching backward from the specified index, or `-1` if there is no such occurrence.
   */
  public int lastIndexOf(String str, int fromIndex);

  /**
   * Returns a string that is a substring of this string.
   * @param beginIndex the beginning index, inclusive.
   * @return the specified substring.
   * @throws IndexOutOfBoundsException if `beginIndex` is negative or larger than the length of this `String` object.
   */
  public String substring(int beginIndex);

  /**
   * Returns a string that is a substring of this string.
   * @param beginIndex the beginning index, inclusive.
   * @param endIndex the ending index, exclusive.
   * @return the specified substring.
   * @throws IndexOutOfBoundsException if the `beginIndex` is negative, or `endIndex` is larger than the length of this `String` object, or `beginIndex` is larger than `endIndex`.
   */
  public String substring(int beginIndex, int endIndex);

  /**
   * Returns a character sequence that is a subsequence of this sequence.
   * @param beginIndex the begin index, inclusive.
   * @param endIndex the end index, exclusive.
   * @return the specified subsequence.
   * @throws IndexOutOfBoundsException if `beginIndex` or `endIndex` is negative, if `endIndex` is greater than `length()`, or if `beginIndex` is greater than `endIndex`
   */
  public CharSequence subSequence(int beginIndex, int endIndex);

  /**
   * Concatenates the specified string to the end of this string.
   * @param str the `String` that is concatenated to the end of this `String`.
   * @return a string that represents the concatenation of this object's characters followed by the string argument's characters.
   */
  public String concat(String str);

  /**
   * Returns a string resulting from replacing all occurrences of `oldChar` in this string with `newChar`.
   * @param oldChar the old character.
   * @param newChar the new character.
   * @return a string derived from this string by replacing every occurrence of `oldChar` with `newChar`.
   */
  public String replace(char oldChar, char newChar);

  /**
   * Tells whether or not this string matches the given regular expression.
   * @param regex the regular expression to which this string is to be matched
   * @return `true` if, and only if, this string matches the given regular expression
   * @throws PatternSyntaxException if the regular expression's syntax is invalid
   */
  public boolean matches(String regex);

  /**
   * Returns true if and only if this string contains the specified sequence of char values.
   * @param s the sequence to search for
   * @return true if this string contains `s`, false otherwise
   */
  public boolean contains(CharSequence s);

  /**
   * Replaces the first substring of this string that matches the given regular expression with the given replacement.
   * @param regex the regular expression to which this string is to be matched
   * @param replacement the string to be substituted for the first match
   * @return The resulting `String`
   * @throws PatternSyntaxException if the regular expression's syntax is invalid
   */
  public String replaceFirst(String regex, String replacement);

  /**
   * Replaces each substring of this string that matches the given regular expression with the given replacement.
   * @param regex the regular expression to which this string is to be matched
   * @param replacement the string to be substituted for each match
   * @return The resulting `String`
   * @throws PatternSyntaxException if the regular expression's syntax is invalid
   */
  public String replaceAll(String regex, String replacement);

  /**
   * Replaces each substring of this string that matches the literal target sequence with the specified literal replacement sequence.
   * @param target The sequence of char values to be replaced
   * @param replacement The replacement sequence of char values
   * @return The resulting string
   */
  public String replace(CharSequence target, CharSequence replacement);

  /**
   * Splits this string around matches of the given regular expression.
   * @param regex the delimiting regular expression
   * @param limit the result threshold, as described above
   * @return the array of strings computed by splitting this string around matches of the given regular expression
   * @throws PatternSyntaxException if the regular expression's syntax is invalid
   */
  public String[] split(String regex, int limit);

  /**
   * Splits this string around matches of the given regular expression and returns both the strings and the matching delimiters.
   * @param regex the delimiting regular expression
   * @param limit the result threshold, as described above
   * @return the array of strings computed by splitting this string around matches of the given regular expression, alternating substrings and matching delimiters
   */
  public String[] splitWithDelimiters(String regex, int limit);

  /**
   * Splits this string around matches of the given regular expression.
   * @param regex the delimiting regular expression
   * @return the array of strings computed by splitting this string around matches of the given regular expression
   * @throws PatternSyntaxException if the regular expression's syntax is invalid
   */
  public String[] split(String regex);

  /**
   * Returns a new String composed of copies of the `CharSequence elements` joined together with a copy of the specified `delimiter`.
   * @param delimiter the delimiter that separates each element
   * @param elements the elements to join together.
   * @return a new `String` that is composed of the `elements` separated by the `delimiter`
   * @throws NullPointerException If `delimiter` or `elements` is `null`
   */
  public static String join(CharSequence delimiter, CharSequence... elements);

  /**
   * Returns a new `String` composed of copies of the `CharSequence elements` joined together with a copy of the specified `delimiter`.
   * @param delimiter a sequence of characters that is used to separate each of the `elements` in the resulting `String`
   * @param elements an `Iterable` that will have its `elements` joined together.
   * @return a new `String` that is composed from the `elements` argument
   * @throws NullPointerException If `delimiter` or `elements` is `null`
   */
  public static String join(CharSequence delimiter, Iterable<? extends CharSequence> elements);

  /**
   * Converts all of the characters in this `String` to lower case using the rules of the given `Locale`.
   * @param locale use the case transformation rules for this locale
   * @return the `String`, converted to lowercase.
   */
  public String toLowerCase(Locale locale);

  /**
   * Converts all of the characters in this `String` to lower case using the rules of the default locale.
   * @return the `String`, converted to lowercase.
   */
  public String toLowerCase();

  /**
   * Converts all of the characters in this `String` to upper case using the rules of the given `Locale`.
   * @param locale use the case transformation rules for this locale
   * @return the `String`, converted to uppercase.
   */
  public String toUpperCase(Locale locale);

  /**
   * Converts all of the characters in this `String` to upper case using the rules of the default locale.
   * @return the `String`, converted to uppercase.
   */
  public String toUpperCase();

  /**
   * Returns a string whose value is this string, with all leading and trailing space removed, where space is defined as any character whose codepoint is less than or equal to `'U+0020'` (the space character).
   * @return a string whose value is this string, with all leading and trailing space removed, or this string if it has no leading or trailing space.
   */
  public String trim();

  /**
   * Returns a string whose value is this string, with all leading and trailing `white space` removed.
   * @return a string whose value is this string, with all leading and trailing white space removed
   */
  public String strip();

  /**
   * Returns a string whose value is this string, with all leading `white space` removed.
   * @return a string whose value is this string, with all leading white space removed
   */
  public String stripLeading();

  /**
   * Returns a string whose value is this string, with all trailing `white space` removed.
   * @return a string whose value is this string, with all trailing white space removed
   */
  public String stripTrailing();

  /**
   * {@return `true` if the string is `empty` or contains only `white space` codepoints, otherwise `false`}
   */
  public boolean isBlank();

  /**
   * Returns a stream of lines extracted from this string, separated by line terminators.
   * @return the stream of lines extracted from this string
   */
  public Stream<String> lines();

  /**
   * Adjusts the indentation of each line of this string based on the value of `n`, and normalizes line termination characters.
   * @param n number of leading `white space characters` to add or remove
   * @return string with indentation adjusted and line endings normalized
   */
  public String indent(int n);

  /**
   * Returns a string whose value is this string, with incidental `white space` removed from the beginning and end of every line.
   * @return string with incidental indentation removed and line terminators normalized
   */
  public String stripIndent();

  /**
   * Returns a string whose value is this string, with escape sequences translated as if in a string literal.
   * @throws IllegalArgumentException when an escape sequence is malformed.
   * @return String with escape sequences translated.
   */
  public String translateEscapes();

  /**
   * This method allows the application of a function to `this` string.
   * @param f a function to apply
   * @return the result of applying the function to this string
   */
  public R transform(Function<? super String, ? extends R> f);

  /**
   * This object (which is already a string!) is itself returned.
   * @return the string itself.
   */
  public String toString();

  /**
   * Returns a stream of `int` zero-extending the `char` values from this sequence.
   * @return an IntStream of char values from this sequence
   */
  public IntStream chars();

  /**
   * Returns a stream of code point values from this sequence.
   * @return an IntStream of Unicode code points from this sequence
   */
  public IntStream codePoints();

  /**
   * Converts this string to a new character array.
   * @return a newly allocated character array whose length is the length of this string and whose contents are initialized to contain the character sequence represented by this string.
   */
  public char[] toCharArray();

  /**
   * Returns a formatted string using the specified format string and arguments.
   * @param format A format string
   * @return A formatted string
   */
  public static String format(String format, Object... args);

  /**
   * Returns a formatted string using the specified locale, format string, and arguments.
   * @param l The `locale` to apply during formatting. If `l` is `null` then no localization is applied.
   * @param format A format string
   * @return A formatted string
   */
  public static String format(Locale l, String format, Object... args);

  /**
   * Formats using this string as the format string, and the supplied arguments.
   * @param args Arguments referenced by the format specifiers in this string.
   * @return A formatted string
   */
  public String formatted(Object... args);

  /**
   * Returns the string representation of the `Object` argument.
   * @param obj an `Object`.
   * @return if the argument is `null`, then a string equal to `"null"`; otherwise, the value of `obj.toString()` is returned.
   */
  public static String valueOf(Object obj);

  /**
   * Returns the string representation of the `char` array argument.
   * @param data the character array.
   * @return a `String` that contains the characters of the character array.
   */
  public static String valueOf(char[] data);

  /**
   * Returns the string representation of a specific subarray of the `char` array argument.
   * @param data the character array.
   * @param offset initial offset of the subarray.
   * @param count length of the subarray.
   * @return a `String` that contains the characters of the specified subarray of the character array.
   * @throws IndexOutOfBoundsException if `offset` is negative, or `count` is negative, or `offset+count` is larger than `data.length`.
   */
  public static String valueOf(char[] data, int offset, int count);

  /**
   * Equivalent to `#valueOf(char[], int, int)`.
   * @param data the character array.
   * @param offset initial offset of the subarray.
   * @param count length of the subarray.
   * @return a `String` that contains the characters of the specified subarray of the character array.
   * @throws IndexOutOfBoundsException if `offset` is negative, or `count` is negative, or `offset+count` is larger than `data.length`.
   */
  public static String copyValueOf(char[] data, int offset, int count);

  /**
   * Equivalent to `#valueOf(char[])`.
   * @param data the character array.
   * @return a `String` that contains the characters of the character array.
   */
  public static String copyValueOf(char[] data);

  /**
   * Returns the string representation of the `boolean` argument.
   * @param b a `boolean`.
   * @return if the argument is `true`, a string equal to `"true"` is returned; otherwise, a string equal to `"false"` is returned.
   */
  public static String valueOf(boolean b);

  /**
   * Returns the string representation of the `char` argument.
   * @param c a `char`.
   * @return a string of length `1` containing as its single character the argument `c`.
   */
  public static String valueOf(char c);

  /**
   * Returns the string representation of the `int` argument.
   * @param i an `int`.
   * @return a string representation of the `int` argument.
   */
  public static String valueOf(int i);

  /**
   * Returns the string representation of the `long` argument.
   * @param l a `long`.
   * @return a string representation of the `long` argument.
   */
  public static String valueOf(long l);

  /**
   * Returns the string representation of the `float` argument.
   * @param f a `float`.
   * @return a string representation of the `float` argument.
   */
  public static String valueOf(float f);

  /**
   * Returns the string representation of the `double` argument.
   * @param d a `double`.
   * @return a string representation of the `double` argument.
   */
  public static String valueOf(double d);

  /**
   * Returns a canonical representation for the string object.
   * @return a string that has the same contents as this string, but is guaranteed to be from a pool of unique strings.
   */
  public String intern();

  /**
   * Returns a string whose value is the concatenation of this string repeated `count` times.
   * @param count number of times to repeat
   * @return A string composed of this string repeated `count` times or the empty string if this string is empty or count is zero
   * @throws IllegalArgumentException if the `count` is negative.
   */
  public String repeat(int count);

  /**
   * Returns an `Optional` containing the nominal descriptor for this instance, which is the instance itself.
   * @return an `Optional` describing the `String` instance
   */
  public Optional<String> describeConstable();

  /**
   * Resolves this instance as a `ConstantDesc`, the result of which is the instance itself.
   * @param lookup ignored
   * @return the `String` instance
   */
  public String resolveConstantDesc(MethodHandles.Lookup lookup);
}
