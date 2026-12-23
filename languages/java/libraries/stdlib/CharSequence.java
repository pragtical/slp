/**
 * A `CharSequence` is a readable sequence of `char` values.
 */
public interface CharSequence {

  /**
   * Returns the length of this character sequence.
   * @return the number of `char`s in this sequence
   */
  public int length();

  /**
   * Returns the `char` value at the specified index.
   * @param index the index of the `char` value to be returned
   * @return the specified `char` value
   * @throws IndexOutOfBoundsException if the `index` argument is negative or not less than `length()`
   */
  public char charAt(int index);

  /**
   * Returns `true` if this character sequence is empty.
   * @return `true` if `#length()` is `0`, otherwise `false`
   */
  public boolean isEmpty();

  /**
   * Returns a `CharSequence` that is a subsequence of this sequence.
   * @param start the start index, inclusive
   * @param end the end index, exclusive
   * @return the specified subsequence
   * @throws IndexOutOfBoundsException if `start` or `end` are negative, if `end` is greater than `length()`, or if `start` is greater than `end`
   */
  public CharSequence subSequence(int start, int end);

  /**
   * Returns a string containing the characters in this sequence in the same order as this sequence.
   * @return a string consisting of exactly this sequence of characters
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
   * Compares two `CharSequence` instances lexicographically.
   * @param cs1 the first `CharSequence`
   * @param cs2 the second `CharSequence`
   * @return the value `0` if the two `CharSequence` are equal; a negative integer if the first `CharSequence` is lexicographically less than the second; or a positive integer if the first `CharSequence` is lexicographically greater than the second.
   */
  public static int compare(CharSequence cs1, CharSequence cs2);

  /**
   * Copies characters from this sequence into the given destination array.
   * @param srcBegin start copying at this offset.
   * @param srcEnd stop copying at this offset.
   * @param dst the array to copy the data into.
   * @param dstBegin offset into `dst`.
   * @throws NullPointerException if `dst` is `null`
   */
  public void getChars(int srcBegin, int srcEnd, char[] dst, int dstBegin);
}
