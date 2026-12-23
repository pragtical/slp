import java.nio.LongBuffer;

/**
 * A long buffer.
 */
public class LongBuffer extends Buffer, Comparable {

  /**
   * Allocates a new long buffer.
   * @param capacity The new buffer's capacity, in longs
   * @return The new long buffer
   * @throws IllegalArgumentException If the `capacity` is a negative integer
   */
  public static LongBuffer allocate(int capacity);

  /**
   * Wraps a long array into a buffer.
   * @param array The array that will back the new buffer
   * @param offset The offset of the subarray to be used; must be non-negative and no larger than `array.length`. The new buffer's position will be set to this value.
   * @param length The length of the subarray to be used; must be non-negative and no larger than `array.length - offset`. The new buffer's limit will be set to `offset + length`.
   * @return The new long buffer
   * @throws IndexOutOfBoundsException If the preconditions on the `offset` and `length` parameters do not hold
   */
  public static LongBuffer wrap(long[] array, int offset, int length);

  /**
   * Wraps a long array into a buffer.
   * @param array The array that will back this buffer
   * @return The new long buffer
   */
  public static LongBuffer wrap(long[] array);

  /**
   * Creates a new long buffer whose content is a shared subsequence of this buffer's content.
   * @return The new long buffer
   */
  public LongBuffer slice();

  /**
   * Creates a new long buffer whose content is a shared subsequence of this buffer's content.
   * @param index The position in this buffer at which the content of the new buffer will start; must be non-negative and no larger than `limit()`
   * @param length The number of elements the new buffer will contain; must be non-negative and no larger than `limit() - index`
   * @return The new buffer
   * @throws IndexOutOfBoundsException If `index` is negative or greater than `limit()`, `length` is negative, or `length > limit() - index`
   */
  public LongBuffer slice(int index, int length);

  /**
   * Creates a new long buffer that shares this buffer's content.
   * @return The new long buffer
   */
  public LongBuffer duplicate();

  /**
   * Creates a new, read-only long buffer that shares this buffer's content.
   * @return The new, read-only long buffer
   */
  public LongBuffer asReadOnlyBuffer();

  /**
   * Relative get method.
   * @return The long at the buffer's current position
   * @throws BufferUnderflowException If the buffer's current position is not smaller than its limit
   */
  public long get();

  /**
   * Relative put method (optional operation).
   * @param l The long to be written
   * @return This buffer
   * @throws BufferOverflowException If this buffer's current position is not smaller than its limit
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public LongBuffer put(long l);

  /**
   * Absolute get method.
   * @param index The index from which the long will be read
   * @return The long at the given index
   * @throws IndexOutOfBoundsException If `index` is negative or not smaller than the buffer's limit
   */
  public long get(int index);

  /**
   * Absolute put method (optional operation).
   * @param index The index at which the long will be written
   * @param l The long value to be written
   * @return This buffer
   * @throws IndexOutOfBoundsException If `index` is negative or not smaller than the buffer's limit
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public LongBuffer put(int index, long l);

  /**
   * Relative bulk get method.
   * @param dst The array into which longs are to be written
   * @param offset The offset within the array of the first long to be written; must be non-negative and no larger than `dst.length`
   * @param length The maximum number of longs to be written to the given array; must be non-negative and no larger than `dst.length - offset`
   * @return This buffer
   * @throws BufferUnderflowException If there are fewer than `length` longs remaining in this buffer
   * @throws IndexOutOfBoundsException If the preconditions on the `offset` and `length` parameters do not hold
   */
  public LongBuffer get(long[] dst, int offset, int length);

  /**
   * Relative bulk get method.
   * @param dst The destination array
   * @return This buffer
   * @throws BufferUnderflowException If there are fewer than `length` longs remaining in this buffer
   */
  public LongBuffer get(long[] dst);

  /**
   * Absolute bulk get method.
   * @param index The index in this buffer from which the first long will be read; must be non-negative and less than `limit()`
   * @param dst The destination array
   * @param offset The offset within the array of the first long to be written; must be non-negative and less than `dst.length`
   * @param length The number of longs to be written to the given array; must be non-negative and no larger than the smaller of `limit() - index` and `dst.length - offset`
   * @return This buffer
   * @throws IndexOutOfBoundsException If the preconditions on the `index`, `offset`, and `length` parameters do not hold
   */
  public LongBuffer get(int index, long[] dst, int offset, int length);

  /**
   * Absolute bulk get method.
   * @param index The index in this buffer from which the first long will be read; must be non-negative and less than `limit()`
   * @param dst The destination array
   * @return This buffer
   * @throws IndexOutOfBoundsException If `index` is negative, not smaller than `limit()`, or `limit() - index < dst.length`
   */
  public LongBuffer get(int index, long[] dst);

  /**
   * Relative bulk put method (optional operation).
   * @param src The source buffer from which longs are to be read; must not be this buffer
   * @return This buffer
   * @throws BufferOverflowException If there is insufficient space in this buffer for the remaining longs in the source buffer
   * @throws IllegalArgumentException If the source buffer is this buffer
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public LongBuffer put(LongBuffer src);

  /**
   * Absolute bulk put method (optional operation).
   * @param index The index in this buffer at which the first long will be written; must be non-negative and less than `limit()`
   * @param src The buffer from which longs are to be read
   * @param offset The index within the source buffer of the first long to be read; must be non-negative and less than `src.limit()`
   * @param length The number of longs to be read from the given buffer; must be non-negative and no larger than the smaller of `limit() - index` and `src.limit() - offset`
   * @return This buffer
   * @throws IndexOutOfBoundsException If the preconditions on the `index`, `offset`, and `length` parameters do not hold
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public LongBuffer put(int index, LongBuffer src, int offset, int length);

  /**
   * Relative bulk put method (optional operation).
   * @param src The array from which longs are to be read
   * @param offset The offset within the array of the first long to be read; must be non-negative and no larger than `src.length`
   * @param length The number of longs to be read from the given array; must be non-negative and no larger than `src.length - offset`
   * @return This buffer
   * @throws BufferOverflowException If there is insufficient space in this buffer
   * @throws IndexOutOfBoundsException If the preconditions on the `offset` and `length` parameters do not hold
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public LongBuffer put(long[] src, int offset, int length);

  /**
   * Relative bulk put method (optional operation).
   * @param src The source array
   * @return This buffer
   * @throws BufferOverflowException If there is insufficient space in this buffer
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public LongBuffer put(long[] src);

  /**
   * Absolute bulk put method (optional operation).
   * @param index The index in this buffer at which the first long will be written; must be non-negative and less than `limit()`
   * @param src The array from which longs are to be read
   * @param offset The offset within the array of the first long to be read; must be non-negative and less than `src.length`
   * @param length The number of longs to be read from the given array; must be non-negative and no larger than the smaller of `limit() - index` and `src.length - offset`
   * @return This buffer
   * @throws IndexOutOfBoundsException If the preconditions on the `index`, `offset`, and `length` parameters do not hold
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public LongBuffer put(int index, long[] src, int offset, int length);

  /**
   * Absolute bulk put method (optional operation).
   * @param index The index in this buffer at which the first long will be written; must be non-negative and less than `limit()`
   * @param src The array from which longs are to be read
   * @return This buffer
   * @throws IndexOutOfBoundsException If `index` is negative, not smaller than `limit()`, or `limit() - index < src.length`
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public LongBuffer put(int index, long[] src);

  /**
   * Tells whether or not this buffer is backed by an accessible long array.
   * @return `true` if, and only if, this buffer is backed by an array and is not read-only
   */
  public boolean hasArray();

  /**
   * Returns the long array that backs this buffer (optional operation).
   * @return The array that backs this buffer
   * @throws ReadOnlyBufferException If this buffer is backed by an array but is read-only
   * @throws UnsupportedOperationException If this buffer is not backed by an accessible array
   */
  public long[] array();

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
  public LongBuffer position(int newPosition);

  /**
   * Sets this buffer's limit.
   * @param newLimit The new limit value; must be non-negative and no larger than this buffer's capacity
   * @return This buffer
   * @throws IllegalArgumentException If the preconditions on `newLimit` do not hold
   */
  public LongBuffer limit(int newLimit);

  /**
   * Sets this buffer's mark at its position.
   * @return This buffer
   */
  public LongBuffer mark();

  /**
   * Resets this buffer's position to the previously-marked position.
   * @return This buffer
   * @throws InvalidMarkException If the mark has not been set
   */
  public LongBuffer reset();

  /**
   * Clears this buffer.
   * @return This buffer
   */
  public LongBuffer clear();

  /**
   * Flips this buffer.
   * @return This buffer
   */
  public LongBuffer flip();

  /**
   * Rewinds this buffer.
   * @return This buffer
   */
  public LongBuffer rewind();

  /**
   * Compacts this buffer (optional operation).
   * @return This buffer
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public LongBuffer compact();

  /**
   * Tells whether or not this long buffer is direct.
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
  public int compareTo(LongBuffer that);

  /**
   * Finds and returns the relative index of the first mismatch between this buffer and a given buffer.
   * @param that The byte buffer to be tested for a mismatch with this buffer
   * @return The relative index of the first mismatch between this and the given buffer, otherwise -1 if no mismatch.
   */
  public int mismatch(LongBuffer that);

  /**
   * Retrieves this buffer's byte order.
   * @return This buffer's byte order
   */
  public ByteOrder order();
}
