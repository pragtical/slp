import java.nio.DoubleBuffer;

/**
 * A double buffer.
 */
public class DoubleBuffer extends Buffer, Comparable {

  /**
   * Allocates a new double buffer.
   * @param capacity The new buffer's capacity, in doubles
   * @return The new double buffer
   * @throws IllegalArgumentException If the `capacity` is a negative integer
   */
  public static DoubleBuffer allocate(int capacity);

  /**
   * Wraps a double array into a buffer.
   * @param array The array that will back the new buffer
   * @param offset The offset of the subarray to be used; must be non-negative and no larger than `array.length`. The new buffer's position will be set to this value.
   * @param length The length of the subarray to be used; must be non-negative and no larger than `array.length - offset`. The new buffer's limit will be set to `offset + length`.
   * @return The new double buffer
   * @throws IndexOutOfBoundsException If the preconditions on the `offset` and `length` parameters do not hold
   */
  public static DoubleBuffer wrap(double[] array, int offset, int length);

  /**
   * Wraps a double array into a buffer.
   * @param array The array that will back this buffer
   * @return The new double buffer
   */
  public static DoubleBuffer wrap(double[] array);

  /**
   * Creates a new double buffer whose content is a shared subsequence of this buffer's content.
   * @return The new double buffer
   */
  public DoubleBuffer slice();

  /**
   * Creates a new double buffer whose content is a shared subsequence of this buffer's content.
   * @param index The position in this buffer at which the content of the new buffer will start; must be non-negative and no larger than `limit()`
   * @param length The number of elements the new buffer will contain; must be non-negative and no larger than `limit() - index`
   * @return The new buffer
   * @throws IndexOutOfBoundsException If `index` is negative or greater than `limit()`, `length` is negative, or `length > limit() - index`
   */
  public DoubleBuffer slice(int index, int length);

  /**
   * Creates a new double buffer that shares this buffer's content.
   * @return The new double buffer
   */
  public DoubleBuffer duplicate();

  /**
   * Creates a new, read-only double buffer that shares this buffer's content.
   * @return The new, read-only double buffer
   */
  public DoubleBuffer asReadOnlyBuffer();

  /**
   * Relative get method.
   * @return The double at the buffer's current position
   * @throws BufferUnderflowException If the buffer's current position is not smaller than its limit
   */
  public double get();

  /**
   * Relative put method (optional operation).
   * @param d The double to be written
   * @return This buffer
   * @throws BufferOverflowException If this buffer's current position is not smaller than its limit
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public DoubleBuffer put(double d);

  /**
   * Absolute get method.
   * @param index The index from which the double will be read
   * @return The double at the given index
   * @throws IndexOutOfBoundsException If `index` is negative or not smaller than the buffer's limit
   */
  public double get(int index);

  /**
   * Absolute put method (optional operation).
   * @param index The index at which the double will be written
   * @param d The double value to be written
   * @return This buffer
   * @throws IndexOutOfBoundsException If `index` is negative or not smaller than the buffer's limit
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public DoubleBuffer put(int index, double d);

  /**
   * Relative bulk get method.
   * @param dst The array into which doubles are to be written
   * @param offset The offset within the array of the first double to be written; must be non-negative and no larger than `dst.length`
   * @param length The maximum number of doubles to be written to the given array; must be non-negative and no larger than `dst.length - offset`
   * @return This buffer
   * @throws BufferUnderflowException If there are fewer than `length` doubles remaining in this buffer
   * @throws IndexOutOfBoundsException If the preconditions on the `offset` and `length` parameters do not hold
   */
  public DoubleBuffer get(double[] dst, int offset, int length);

  /**
   * Relative bulk get method.
   * @param dst The destination array
   * @return This buffer
   * @throws BufferUnderflowException If there are fewer than `length` doubles remaining in this buffer
   */
  public DoubleBuffer get(double[] dst);

  /**
   * Absolute bulk get method.
   * @param index The index in this buffer from which the first double will be read; must be non-negative and less than `limit()`
   * @param dst The destination array
   * @param offset The offset within the array of the first double to be written; must be non-negative and less than `dst.length`
   * @param length The number of doubles to be written to the given array; must be non-negative and no larger than the smaller of `limit() - index` and `dst.length - offset`
   * @return This buffer
   * @throws IndexOutOfBoundsException If the preconditions on the `index`, `offset`, and `length` parameters do not hold
   */
  public DoubleBuffer get(int index, double[] dst, int offset, int length);

  /**
   * Absolute bulk get method.
   * @param index The index in this buffer from which the first double will be read; must be non-negative and less than `limit()`
   * @param dst The destination array
   * @return This buffer
   * @throws IndexOutOfBoundsException If `index` is negative, not smaller than `limit()`, or `limit() - index < dst.length`
   */
  public DoubleBuffer get(int index, double[] dst);

  /**
   * Relative bulk put method (optional operation).
   * @param src The source buffer from which doubles are to be read; must not be this buffer
   * @return This buffer
   * @throws BufferOverflowException If there is insufficient space in this buffer for the remaining doubles in the source buffer
   * @throws IllegalArgumentException If the source buffer is this buffer
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public DoubleBuffer put(DoubleBuffer src);

  /**
   * Absolute bulk put method (optional operation).
   * @param index The index in this buffer at which the first double will be written; must be non-negative and less than `limit()`
   * @param src The buffer from which doubles are to be read
   * @param offset The index within the source buffer of the first double to be read; must be non-negative and less than `src.limit()`
   * @param length The number of doubles to be read from the given buffer; must be non-negative and no larger than the smaller of `limit() - index` and `src.limit() - offset`
   * @return This buffer
   * @throws IndexOutOfBoundsException If the preconditions on the `index`, `offset`, and `length` parameters do not hold
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public DoubleBuffer put(int index, DoubleBuffer src, int offset, int length);

  /**
   * Relative bulk put method (optional operation).
   * @param src The array from which doubles are to be read
   * @param offset The offset within the array of the first double to be read; must be non-negative and no larger than `src.length`
   * @param length The number of doubles to be read from the given array; must be non-negative and no larger than `src.length - offset`
   * @return This buffer
   * @throws BufferOverflowException If there is insufficient space in this buffer
   * @throws IndexOutOfBoundsException If the preconditions on the `offset` and `length` parameters do not hold
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public DoubleBuffer put(double[] src, int offset, int length);

  /**
   * Relative bulk put method (optional operation).
   * @param src The source array
   * @return This buffer
   * @throws BufferOverflowException If there is insufficient space in this buffer
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public DoubleBuffer put(double[] src);

  /**
   * Absolute bulk put method (optional operation).
   * @param index The index in this buffer at which the first double will be written; must be non-negative and less than `limit()`
   * @param src The array from which doubles are to be read
   * @param offset The offset within the array of the first double to be read; must be non-negative and less than `src.length`
   * @param length The number of doubles to be read from the given array; must be non-negative and no larger than the smaller of `limit() - index` and `src.length - offset`
   * @return This buffer
   * @throws IndexOutOfBoundsException If the preconditions on the `index`, `offset`, and `length` parameters do not hold
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public DoubleBuffer put(int index, double[] src, int offset, int length);

  /**
   * Absolute bulk put method (optional operation).
   * @param index The index in this buffer at which the first double will be written; must be non-negative and less than `limit()`
   * @param src The array from which doubles are to be read
   * @return This buffer
   * @throws IndexOutOfBoundsException If `index` is negative, not smaller than `limit()`, or `limit() - index < src.length`
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public DoubleBuffer put(int index, double[] src);

  /**
   * Tells whether or not this buffer is backed by an accessible double array.
   * @return `true` if, and only if, this buffer is backed by an array and is not read-only
   */
  public boolean hasArray();

  /**
   * Returns the double array that backs this buffer (optional operation).
   * @return The array that backs this buffer
   * @throws ReadOnlyBufferException If this buffer is backed by an array but is read-only
   * @throws UnsupportedOperationException If this buffer is not backed by an accessible array
   */
  public double[] array();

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
  public DoubleBuffer position(int newPosition);

  /**
   * Sets this buffer's limit.
   * @param newLimit The new limit value; must be non-negative and no larger than this buffer's capacity
   * @return This buffer
   * @throws IllegalArgumentException If the preconditions on `newLimit` do not hold
   */
  public DoubleBuffer limit(int newLimit);

  /**
   * Sets this buffer's mark at its position.
   * @return This buffer
   */
  public DoubleBuffer mark();

  /**
   * Resets this buffer's position to the previously-marked position.
   * @return This buffer
   * @throws InvalidMarkException If the mark has not been set
   */
  public DoubleBuffer reset();

  /**
   * Clears this buffer.
   * @return This buffer
   */
  public DoubleBuffer clear();

  /**
   * Flips this buffer.
   * @return This buffer
   */
  public DoubleBuffer flip();

  /**
   * Rewinds this buffer.
   * @return This buffer
   */
  public DoubleBuffer rewind();

  /**
   * Compacts this buffer (optional operation).
   * @return This buffer
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public DoubleBuffer compact();

  /**
   * Tells whether or not this double buffer is direct.
   * @return `true` if, and only if, this buffer is direct
   */
  public boolean isDirect();

  /**
   * Returns a string summarizing the state of this buffer.
   * @return A summary string
   */
  public String toString();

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
  public int compareTo(DoubleBuffer that);

  /**
   * Finds and returns the relative index of the first mismatch between this buffer and a given buffer.
   * @param that The byte buffer to be tested for a mismatch with this buffer
   * @return The relative index of the first mismatch between this and the given buffer, otherwise -1 if no mismatch.
   */
  public int mismatch(DoubleBuffer that);

  /**
   * Retrieves this buffer's byte order.
   * @return This buffer's byte order
   */
  public ByteOrder order();
}
