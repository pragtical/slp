/**
 * A mutable sequence of characters.
 */
public class StringBuilder extends AbstractStringBuilder, Appendable, Serializable, Comparable, CharSequence {

  /**
   * Constructs a string builder with no characters in it and an initial capacity of 16 characters.
   */
  public StringBuilder();

  /**
   * Constructs a string builder with no characters in it and an initial capacity specified by the `capacity` argument.
   * @param capacity the initial capacity.
   * @throws NegativeArraySizeException if the `capacity` argument is less than `0`.
   */
  public StringBuilder(int capacity);

  /**
   * Constructs a string builder initialized to the contents of the specified string.
   * @param str the initial contents of the buffer.
   */
  public StringBuilder(String str);

  /**
   * Constructs a string builder that contains the same characters as the specified `CharSequence`.
   * @param seq the sequence to copy.
   */
  public StringBuilder(CharSequence seq);

  /**
   * Compares two `StringBuilder` instances lexicographically.
   * @param another the `StringBuilder` to be compared with
   */
  public int compareTo(StringBuilder another);

  /**
   * Appends the string representation of the `Object` argument.
   * @param obj an `Object`.
   * @return a reference to this object.
   */
  public StringBuilder append(Object obj);

  /**
   * Appends the specified string to this character sequence.
   * @param str a string.
   * @return a reference to this object.
   */
  public StringBuilder append(String str);

  /**
   * Appends the specified `StringBuffer` to this sequence.
   * @param sb the `StringBuffer` to append.
   * @return a reference to this object.
   */
  public StringBuilder append(StringBuffer sb);

  /**
   * Append the supplied content to this mutable sequence. Chain successive calls on the
   *
   * returned builder.
   */
  public StringBuilder append(CharSequence s);

  /**
   * Appends a subsequence of the specified `CharSequence` to this sequence.
   * @param s the sequence to append.
   * @param start the starting index of the subsequence to be appended.
   * @param end the end index of the subsequence to be appended.
   * @return a reference to this object.
   * @throws IndexOutOfBoundsException if `start` is negative, or `start` is greater than `end` or `end` is greater than `s.length()`
   */
  public StringBuilder append(CharSequence s, int start, int end);

  /**
   * Appends the string representation of the `char` array argument to this sequence.
   * @param str the characters to be appended.
   * @return a reference to this object.
   */
  public StringBuilder append(char[] str);

  /**
   * Appends the string representation of a subarray of the `char` array argument to this sequence.
   * @param str the characters to be appended.
   * @param offset the index of the first `char` to append.
   * @param len the number of `char`s to append.
   * @return a reference to this object.
   * @throws IndexOutOfBoundsException if `offset < 0` or `len < 0` or `offset+len > str.length`
   */
  public StringBuilder append(char[] str, int offset, int len);

  /**
   * Appends the string representation of the `boolean` argument to the sequence.
   * @param b a `boolean`.
   * @return a reference to this object.
   */
  public StringBuilder append(boolean b);

  /**
   * Appends the string representation of the `char` argument to this sequence.
   * @param c a `char`.
   * @return a reference to this object.
   */
  public StringBuilder append(char c);

  /**
   * Appends the string representation of the `int` argument to this sequence.
   * @param i an `int`.
   * @return a reference to this object.
   */
  public StringBuilder append(int i);

  /**
   * Append the supplied content to this mutable sequence. Chain successive calls on the
   *
   * returned builder.
   */
  public StringBuilder append(long lng);

  /**
   * Appends the string representation of the `float` argument to this sequence.
   * @param f a `float`.
   * @return a reference to this object.
   */
  public StringBuilder append(float f);

  /**
   * Appends the string representation of the `double` argument to this sequence.
   * @param d a `double`.
   * @return a reference to this object.
   */
  public StringBuilder append(double d);

  /**
   * Appends the string representation of the `codePoint` argument to this sequence.
   * @param codePoint a Unicode code point
   * @return a reference to this object.
   * @throws IllegalArgumentException if the specified `codePoint` isn't a valid Unicode code point
   */
  public StringBuilder appendCodePoint(int codePoint);

  /**
   * Removes the characters in a substring of this sequence.
   * @param start The beginning index, inclusive.
   * @param end The ending index, exclusive.
   * @return This object.
   * @throws StringIndexOutOfBoundsException if `start` is negative, greater than `length()`, or greater than `end`.
   */
  public StringBuilder delete(int start, int end);

  /**
   * Removes the `char` at the specified position in this sequence.
   * @param index Index of `char` to remove
   * @return This object.
   * @throws StringIndexOutOfBoundsException if the `index` is negative or greater than or equal to `length()`.
   */
  public StringBuilder deleteCharAt(int index);

  /**
   * Replaces the characters in a substring of this sequence with characters in the specified `String`.
   * @param start The beginning index, inclusive.
   * @param end The ending index, exclusive.
   * @param str String that will replace previous contents.
   * @return This object.
   * @throws StringIndexOutOfBoundsException if `start` is negative, greater than `length()`, or greater than `end`.
   */
  public StringBuilder replace(int start, int end, String str);

  /**
   * Inserts the string representation of a subarray of the `str` array argument into this sequence.
   * @param index position at which to insert subarray.
   * @param str A `char` array.
   * @param offset the index of the first `char` in subarray to be inserted.
   * @param len the number of `char`s in the subarray to be inserted.
   * @return This object
   * @throws StringIndexOutOfBoundsException if `index` is negative or greater than `length()`, or `offset` or `len` are negative, or `(offset+len)` is greater than `str.length`.
   */
  public StringBuilder insert(int index, char[] str, int offset, int len);

  /**
   * Inserts the string representation of the `Object` argument into this character sequence.
   * @param offset the offset.
   * @param obj an `Object`.
   * @return a reference to this object.
   * @throws StringIndexOutOfBoundsException if the offset is invalid.
   */
  public StringBuilder insert(int offset, Object obj);

  /**
   * Inserts the string into this character sequence.
   * @param offset the offset.
   * @param str a string.
   * @return a reference to this object.
   * @throws StringIndexOutOfBoundsException if the offset is invalid.
   */
  public StringBuilder insert(int offset, String str);

  /**
   * Inserts the string representation of the `char` array argument into this sequence.
   * @param offset the offset.
   * @param str a character array.
   * @return a reference to this object.
   * @throws StringIndexOutOfBoundsException if the offset is invalid.
   */
  public StringBuilder insert(int offset, char[] str);

  /**
   * Inserts the specified `CharSequence` into this sequence.
   * @param dstOffset the offset.
   * @param s the sequence to be inserted
   * @return a reference to this object.
   * @throws IndexOutOfBoundsException if the offset is invalid.
   */
  public StringBuilder insert(int dstOffset, CharSequence s);

  /**
   * Inserts a subsequence of the specified `CharSequence` into this sequence.
   * @param dstOffset the offset in this sequence.
   * @param s the sequence to be inserted.
   * @param start the starting index of the subsequence to be inserted.
   * @param end the end index of the subsequence to be inserted.
   * @return a reference to this object.
   * @throws IndexOutOfBoundsException if `dstOffset` is negative or greater than `this.length()`, or `start` or `end` are negative, or `start` is greater than `end` or `end` is greater than `s.length()`
   */
  public StringBuilder insert(int dstOffset, CharSequence s, int start, int end);

  /**
   * Inserts the string representation of the `boolean` argument into this sequence.
   * @param offset the offset.
   * @param b a `boolean`.
   * @return a reference to this object.
   * @throws StringIndexOutOfBoundsException if the offset is invalid.
   */
  public StringBuilder insert(int offset, boolean b);

  /**
   * Inserts the string representation of the `char` argument into this sequence.
   * @param offset the offset.
   * @param c a `char`.
   * @return a reference to this object.
   * @throws IndexOutOfBoundsException if the offset is invalid.
   */
  public StringBuilder insert(int offset, char c);

  /**
   * Inserts the string representation of the second `int` argument into this sequence.
   * @param offset the offset.
   * @param i an `int`.
   * @return a reference to this object.
   * @throws StringIndexOutOfBoundsException if the offset is invalid.
   */
  public StringBuilder insert(int offset, int i);

  /**
   * Inserts the string representation of the `long` argument into this sequence.
   * @param offset the offset.
   * @param l a `long`.
   * @return a reference to this object.
   * @throws StringIndexOutOfBoundsException if the offset is invalid.
   */
  public StringBuilder insert(int offset, long l);

  /**
   * Inserts the string representation of the `float` argument into this sequence.
   * @param offset the offset.
   * @param f a `float`.
   * @return a reference to this object.
   * @throws StringIndexOutOfBoundsException if the offset is invalid.
   */
  public StringBuilder insert(int offset, float f);

  /**
   * Inserts the string representation of the `double` argument into this sequence.
   * @param offset the offset.
   * @param d a `double`.
   * @return a reference to this object.
   * @throws StringIndexOutOfBoundsException if the offset is invalid.
   */
  public StringBuilder insert(int offset, double d);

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
   * Causes this character sequence to be replaced by the reverse of the sequence.
   * @return a reference to this object.
   */
  public StringBuilder reverse();

  /**
   * Repeats `count` copies of the string representation of the `codePoint` argument to this sequence.
   * @param codePoint code point to append
   * @param count number of times to copy
   * @return a reference to this object.
   * @throws IllegalArgumentException if the specified `codePoint` is not a valid Unicode code point or if `count` is negative.
   */
  public StringBuilder repeat(int codePoint, int count);

  /**
   * Appends `count` copies of the specified `CharSequence` `cs` to this sequence.
   * @param cs a `CharSequence`
   * @param count number of times to copy
   * @return a reference to this object.
   * @throws IllegalArgumentException if `count` is negative
   */
  public StringBuilder repeat(CharSequence cs, int count);

  /**
   * Returns a string representing the data in this sequence.
   * @return a string representation of this sequence of characters.
   */
  public String toString();

  /**
   * Returns the length (character count).
   * @return the length of the sequence of characters currently represented by this object
   */
  public int length();

  /**
   * Returns the current capacity.
   * @return the current capacity
   */
  public int capacity();

  /**
   * Ensures that the capacity is at least equal to the specified minimum.
   * @param minimumCapacity the minimum desired capacity.
   */
  public void ensureCapacity(int minimumCapacity);

  /**
   * Attempts to reduce storage used for the character sequence.
   */
  public void trimToSize();

  /**
   * Sets the length of the character sequence.
   * @param newLength the new length
   * @throws IndexOutOfBoundsException if the `newLength` argument is negative.
   */
  public void setLength(int newLength);

  /**
   * Returns the `char` value in this sequence at the specified index.
   * @param index the index of the desired `char` value.
   * @return the `char` value at the specified index.
   * @throws IndexOutOfBoundsException if `index` is negative or greater than or equal to `length()`.
   */
  public char charAt(int index);

  /**
   * Returns the character (Unicode code point) at the specified index.
   * @param index the index to the `char` values
   * @return the code point value of the character at the `index`
   * @throws IndexOutOfBoundsException if the `index` argument is negative or not less than the length of this sequence.
   */
  public int codePointAt(int index);

  /**
   * Returns the character (Unicode code point) before the specified index.
   * @param index the index following the code point that should be returned
   * @return the Unicode code point value before the given index.
   * @throws IndexOutOfBoundsException if the `index` argument is less than 1 or greater than the length of this sequence.
   */
  public int codePointBefore(int index);

  /**
   * Returns the number of Unicode code points in the specified text range of this sequence.
   * @param beginIndex the index to the first `char` of the text range.
   * @param endIndex the index after the last `char` of the text range.
   * @return the number of Unicode code points in the specified text range
   * @throws IndexOutOfBoundsException if the `beginIndex` is negative, or `endIndex` is larger than the length of this sequence, or `beginIndex` is larger than `endIndex`.
   */
  public int codePointCount(int beginIndex, int endIndex);

  /**
   * Returns the index within this sequence that is offset from the given `index` by `codePointOffset` code points.
   * @param index the index to be offset
   * @param codePointOffset the offset in code points
   * @return the index within this sequence
   */
  public int offsetByCodePoints(int index, int codePointOffset);

  /**
   * {@inheritDoc CharSequence}
   */
  public void getChars(int srcBegin, int srcEnd, char[] dst, int dstBegin);

  /**
   * The character at the specified index is set to `ch`.
   * @param index the index of the character to modify.
   * @param ch the new character.
   * @throws IndexOutOfBoundsException if `index` is negative or greater than or equal to `length()`.
   */
  public void setCharAt(int index, char ch);

  /**
   * Appends the string representation of the `long` argument to this sequence.
   * @param l a `long`.
   * @return a reference to this object.
   */
  public AbstractStringBuilder append(long l);

  /**
   * Returns a `String` that contains a subsequence of characters currently contained in this character sequence.
   * @param start The beginning index, inclusive.
   * @return A string containing the specified subsequence of characters.
   * @throws StringIndexOutOfBoundsException if `start` is less than zero, or greater than the length of this object.
   */
  public String substring(int start);

  /**
   * Returns a character sequence that is a subsequence of this sequence.
   * @param start the start index, inclusive.
   * @param end the end index, exclusive.
   * @return the specified subsequence.
   * @throws IndexOutOfBoundsException if `start` or `end` are negative, if `end` is greater than `length()`, or if `start` is greater than `end`
   */
  public CharSequence subSequence(int start, int end);

  /**
   * Returns a `String` that contains a subsequence of characters currently contained in this sequence.
   * @param start The beginning index, inclusive.
   * @param end The ending index, exclusive.
   * @return A string containing the specified subsequence of characters.
   * @throws StringIndexOutOfBoundsException if `start` or `end` are negative or greater than `length()`, or `start` is greater than `end`.
   */
  public String substring(int start, int end);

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
}
