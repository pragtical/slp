import java.nio.CharBuffer;

/**
 * A char buffer.
 */
public class CharBuffer extends Buffer, Comparable, Appendable, CharSequence, Readable {

  /**
   * Allocates a new char buffer.
   * @param capacity The new buffer's capacity, in chars
   * @return The new char buffer
   * @throws IllegalArgumentException If the `capacity` is a negative integer
   */
  public static CharBuffer allocate(int capacity);

  /**
   * Wraps a char array into a buffer.
   * @param array The array that will back the new buffer
   * @param offset The offset of the subarray to be used; must be non-negative and no larger than `array.length`. The new buffer's position will be set to this value.
   * @param length The length of the subarray to be used; must be non-negative and no larger than `array.length - offset`. The new buffer's limit will be set to `offset + length`.
   * @return The new char buffer
   * @throws IndexOutOfBoundsException If the preconditions on the `offset` and `length` parameters do not hold
   */
  public static CharBuffer wrap(char[] array, int offset, int length);

  /**
   * Wraps a char array into a buffer.
   * @param array The array that will back this buffer
   * @return The new char buffer
   */
  public static CharBuffer wrap(char[] array);

  /**
   * Attempts to read characters into the specified character buffer.
   * @param target the buffer to read characters into
   * @return The number of characters added to the buffer, possibly zero, or -1 if this source of characters is at its end
   * @throws IOException if an I/O error occurs
   * @throws ReadOnlyBufferException if target is a read only buffer, even if its length is zero
   */
  public int read(CharBuffer target);

  /**
   * Wraps a character sequence into a buffer.
   * @param csq The character sequence from which the new character buffer is to be created
   * @param start The index of the first character to be used; must be non-negative and no larger than `csq.length()`. The new buffer's position will be set to this value.
   * @param end The index of the character following the last character to be used; must be no smaller than `start` and no larger than `csq.length()`. The new buffer's limit will be set to this value.
   * @return The new character buffer
   * @throws IndexOutOfBoundsException If the preconditions on the `start` and `end` parameters do not hold
   */
  public static CharBuffer wrap(CharSequence csq, int start, int end);

  /**
   * Wraps a character sequence into a buffer.
   * @param csq The character sequence from which the new character buffer is to be created
   * @return The new character buffer
   */
  public static CharBuffer wrap(CharSequence csq);

  /**
   * Creates a new char buffer whose content is a shared subsequence of this buffer's content.
   * @return The new char buffer
   */
  public CharBuffer slice();

  /**
   * Creates a new char buffer whose content is a shared subsequence of this buffer's content.
   * @param index The position in this buffer at which the content of the new buffer will start; must be non-negative and no larger than `limit()`
   * @param length The number of elements the new buffer will contain; must be non-negative and no larger than `limit() - index`
   * @return The new buffer
   * @throws IndexOutOfBoundsException If `index` is negative or greater than `limit()`, `length` is negative, or `length > limit() - index`
   */
  public CharBuffer slice(int index, int length);

  /**
   * Creates a new char buffer that shares this buffer's content.
   * @return The new char buffer
   */
  public CharBuffer duplicate();

  /**
   * Creates a new, read-only char buffer that shares this buffer's content.
   * @return The new, read-only char buffer
   */
  public CharBuffer asReadOnlyBuffer();

  /**
   * Relative get method.
   * @return The char at the buffer's current position
   * @throws BufferUnderflowException If the buffer's current position is not smaller than its limit
   */
  public char get();

  /**
   * Relative put method (optional operation).
   * @param c The char to be written
   * @return This buffer
   * @throws BufferOverflowException If this buffer's current position is not smaller than its limit
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public CharBuffer put(char c);

  /**
   * Absolute get method.
   * @param index The index from which the char will be read
   * @return The char at the given index
   * @throws IndexOutOfBoundsException If `index` is negative or not smaller than the buffer's limit
   */
  public char get(int index);

  /**
   * Absolute put method (optional operation).
   * @param index The index at which the char will be written
   * @param c The char value to be written
   * @return This buffer
   * @throws IndexOutOfBoundsException If `index` is negative or not smaller than the buffer's limit
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public CharBuffer put(int index, char c);

  /**
   * Relative bulk get method.
   * @param dst The array into which chars are to be written
   * @param offset The offset within the array of the first char to be written; must be non-negative and no larger than `dst.length`
   * @param length The maximum number of chars to be written to the given array; must be non-negative and no larger than `dst.length - offset`
   * @return This buffer
   * @throws BufferUnderflowException If there are fewer than `length` chars remaining in this buffer
   * @throws IndexOutOfBoundsException If the preconditions on the `offset` and `length` parameters do not hold
   */
  public CharBuffer get(char[] dst, int offset, int length);

  /**
   * Relative bulk get method.
   * @param dst The destination array
   * @return This buffer
   * @throws BufferUnderflowException If there are fewer than `length` chars remaining in this buffer
   */
  public CharBuffer get(char[] dst);

  /**
   * Absolute bulk get method.
   * @param index The index in this buffer from which the first char will be read; must be non-negative and less than `limit()`
   * @param dst The destination array
   * @param offset The offset within the array of the first char to be written; must be non-negative and less than `dst.length`
   * @param length The number of chars to be written to the given array; must be non-negative and no larger than the smaller of `limit() - index` and `dst.length - offset`
   * @return This buffer
   * @throws IndexOutOfBoundsException If the preconditions on the `index`, `offset`, and `length` parameters do not hold
   */
  public CharBuffer get(int index, char[] dst, int offset, int length);

  /**
   * Absolute bulk get method.
   * @param index The index in this buffer from which the first char will be read; must be non-negative and less than `limit()`
   * @param dst The destination array
   * @return This buffer
   * @throws IndexOutOfBoundsException If `index` is negative, not smaller than `limit()`, or `limit() - index < dst.length`
   */
  public CharBuffer get(int index, char[] dst);

  /**
   * Relative bulk put method (optional operation).
   * @param src The source buffer from which chars are to be read; must not be this buffer
   * @return This buffer
   * @throws BufferOverflowException If there is insufficient space in this buffer for the remaining chars in the source buffer
   * @throws IllegalArgumentException If the source buffer is this buffer
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public CharBuffer put(CharBuffer src);

  /**
   * Absolute bulk put method (optional operation).
   * @param index The index in this buffer at which the first char will be written; must be non-negative and less than `limit()`
   * @param src The buffer from which chars are to be read
   * @param offset The index within the source buffer of the first char to be read; must be non-negative and less than `src.limit()`
   * @param length The number of chars to be read from the given buffer; must be non-negative and no larger than the smaller of `limit() - index` and `src.limit() - offset`
   * @return This buffer
   * @throws IndexOutOfBoundsException If the preconditions on the `index`, `offset`, and `length` parameters do not hold
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public CharBuffer put(int index, CharBuffer src, int offset, int length);

  /**
   * Relative bulk put method (optional operation).
   * @param src The array from which chars are to be read
   * @param offset The offset within the array of the first char to be read; must be non-negative and no larger than `src.length`
   * @param length The number of chars to be read from the given array; must be non-negative and no larger than `src.length - offset`
   * @return This buffer
   * @throws BufferOverflowException If there is insufficient space in this buffer
   * @throws IndexOutOfBoundsException If the preconditions on the `offset` and `length` parameters do not hold
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public CharBuffer put(char[] src, int offset, int length);

  /**
   * Relative bulk put method (optional operation).
   * @param src The source array
   * @return This buffer
   * @throws BufferOverflowException If there is insufficient space in this buffer
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public CharBuffer put(char[] src);

  /**
   * Absolute bulk put method (optional operation).
   * @param index The index in this buffer at which the first char will be written; must be non-negative and less than `limit()`
   * @param src The array from which chars are to be read
   * @param offset The offset within the array of the first char to be read; must be non-negative and less than `src.length`
   * @param length The number of chars to be read from the given array; must be non-negative and no larger than the smaller of `limit() - index` and `src.length - offset`
   * @return This buffer
   * @throws IndexOutOfBoundsException If the preconditions on the `index`, `offset`, and `length` parameters do not hold
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public CharBuffer put(int index, char[] src, int offset, int length);

  /**
   * Absolute bulk put method (optional operation).
   * @param index The index in this buffer at which the first char will be written; must be non-negative and less than `limit()`
   * @param src The array from which chars are to be read
   * @return This buffer
   * @throws IndexOutOfBoundsException If `index` is negative, not smaller than `limit()`, or `limit() - index < src.length`
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public CharBuffer put(int index, char[] src);

  /**
   * Relative bulk put method (optional operation).
   * @param src The string from which chars are to be read
   * @param start The offset within the string of the first char to be read; must be non-negative and no larger than `string.length()`
   * @param end The offset within the string of the last char to be read, plus one; must be non-negative and no larger than `string.length()`
   * @return This buffer
   * @throws BufferOverflowException If there is insufficient space in this buffer
   * @throws IndexOutOfBoundsException If the preconditions on the `start` and `end` parameters do not hold
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public CharBuffer put(String src, int start, int end);

  /**
   * Relative bulk put method (optional operation).
   * @param src The source string
   * @return This buffer
   * @throws BufferOverflowException If there is insufficient space in this buffer
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public CharBuffer put(String src);

  /**
   * Tells whether or not this buffer is backed by an accessible char array.
   * @return `true` if, and only if, this buffer is backed by an array and is not read-only
   */
  public boolean hasArray();

  /**
   * Returns the char array that backs this buffer (optional operation).
   * @return The array that backs this buffer
   * @throws ReadOnlyBufferException If this buffer is backed by an array but is read-only
   * @throws UnsupportedOperationException If this buffer is not backed by an accessible array
   */
  public char[] array();

  /**
   * Returns the offset within this buffer's backing array of the first element of the buffer (optional operation).
   * @return The offset within this buffer's array of the first element of the buffer
   * @throws ReadOnlyBufferException If this buffer is backed by an array but is read-only
   * @throws UnsupportedOperationException If this buffer is not backed by an accessible array
   */
  public int arrayOffset();

  /**
   * Sets this buffer's position.
   * @param newPosition The new position value; must be non-negative and no larger than the current limit
   * @return This buffer
   * @throws IllegalArgumentException If the preconditions on `newPosition` do not hold
   */
  public CharBuffer position(int newPosition);

  /**
   * Sets this buffer's limit.
   * @param newLimit The new limit value; must be non-negative and no larger than this buffer's capacity
   * @return This buffer
   * @throws IllegalArgumentException If the preconditions on `newLimit` do not hold
   */
  public CharBuffer limit(int newLimit);

  /**
   * Sets this buffer's mark at its position.
   * @return This buffer
   */
  public CharBuffer mark();

  /**
   * Resets this buffer's position to the previously-marked position.
   * @return This buffer
   * @throws InvalidMarkException If the mark has not been set
   */
  public CharBuffer reset();

  /**
   * Clears this buffer.
   * @return This buffer
   */
  public CharBuffer clear();

  /**
   * Flips this buffer.
   * @return This buffer
   */
  public CharBuffer flip();

  /**
   * Rewinds this buffer.
   * @return This buffer
   */
  public CharBuffer rewind();

  /**
   * Compacts this buffer (optional operation).
   * @return This buffer
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public CharBuffer compact();

  /**
   * Tells whether or not this char buffer is direct.
   * @return `true` if, and only if, this buffer is direct
   */
  public boolean isDirect();

  /**
   * Returns the current hash code of this buffer.
   * @return The current hash code of this buffer
   */
  public int hashCode();

  /**
   * Tells whether or not this buffer is equal to another object.
   * @param ob The object to which this buffer is to be compared
   * @return `true` if, and only if, this buffer is equal to the given object
   */
  public boolean equals(Object ob);

  /**
   * Compares this buffer to another.
   * @return A negative integer, zero, or a positive integer as this buffer is less than, equal to, or greater than the given buffer
   */
  public int compareTo(CharBuffer that);

  /**
   * Finds and returns the relative index of the first mismatch between this buffer and a given buffer.
   * @param that The byte buffer to be tested for a mismatch with this buffer
   * @return The relative index of the first mismatch between this and the given buffer, otherwise -1 if no mismatch.
   */
  public int mismatch(CharBuffer that);

  /**
   * Relative bulk get method.
   * @param srcBegin The index in this buffer, relative to the current position, of the first character to read; must be non-negative and less than `limit() - position()`
   * @param srcEnd The index in this buffer, relative to the current position, after the last character to read; must be greater than or equal to `srcBegin` and less than or equal to `limit() - position()`
   * @param dst The destination array
   * @param dstBegin The offset within the array of the first character to be written; must be non-negative and less than `dst.length`
   * @throws IndexOutOfBoundsException If the preconditions on the `srcBegin`, `srcEnd`, and `dstBegin` parameters do not hold
   */
  public void getChars(int srcBegin, int srcEnd, char[] dst, int dstBegin);

  /**
   * Returns a string containing the characters in this buffer.
   * @return The specified string
   */
  public String toString();

  /**
   * Returns the length of this character buffer.
   * @return The length of this character buffer
   */
  public int length();

  /**
   * Returns `true` if this character buffer is empty.
   * @return `true` if there are `0` remaining characters, otherwise `false`
   */
  public boolean isEmpty();

  /**
   * Reads the character at the given index relative to the current position.
   * @param index The index of the character to be read, relative to the position; must be non-negative and smaller than `remaining()`
   * @return The character at index `position() + index`
   * @throws IndexOutOfBoundsException If the preconditions on `index` do not hold
   */
  public char charAt(int index);

  /**
   * Creates a new character buffer that represents the specified subsequence of this buffer, relative to the current position.
   * @param start The index, relative to the current position, of the first character in the subsequence; must be non-negative and no larger than `remaining()`
   * @param end The index, relative to the current position, of the character following the last character in the subsequence; must be no smaller than `start` and no larger than `remaining()`
   * @return The new character buffer
   * @throws IndexOutOfBoundsException If the preconditions on `start` and `end` do not hold
   */
  public CharBuffer subSequence(int start, int end);

  /**
   * Appends the specified character sequence to this buffer (optional operation).
   * @param csq The character sequence to append. If `csq` is `null`, then the four characters `"null"` are appended to this character buffer.
   * @return This buffer
   * @throws BufferOverflowException If there is insufficient space in this buffer
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public CharBuffer append(CharSequence csq);

  /**
   * Appends a subsequence of the specified character sequence to this buffer (optional operation).
   * @param csq The character sequence from which a subsequence will be appended. If `csq` is `null`, then characters will be appended as if `csq` contained the four characters `"null"`.
   * @return This buffer
   * @throws BufferOverflowException If there is insufficient space in this buffer
   * @throws IndexOutOfBoundsException If `start` or `end` are negative, `start` is greater than `end`, or `end` is greater than `csq.length()`
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public CharBuffer append(CharSequence csq, int start, int end);

  /**
   * Appends the specified char to this buffer (optional operation).
   * @param c The 16-bit char to append
   * @return This buffer
   * @throws BufferOverflowException If there is insufficient space in this buffer
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public CharBuffer append(char c);

  /**
   * Retrieves this buffer's byte order.
   * @return This buffer's byte order
   */
  public ByteOrder order();

  /**
   * Returns a stream of `int` zero-extending the `char` values from this sequence.
   * @return an IntStream of char values from this sequence
   */
  public IntStream chars();
}
