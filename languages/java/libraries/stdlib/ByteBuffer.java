import java.nio.ByteBuffer;

/**
 * A byte buffer.
 */
public class ByteBuffer extends Buffer, Comparable {

  /**
   * Allocates a new direct byte buffer.
   * @param capacity The new buffer's capacity, in bytes
   * @return The new byte buffer
   * @throws IllegalArgumentException If the `capacity` is a negative integer
   */
  public static ByteBuffer allocateDirect(int capacity);

  /**
   * Allocates a new byte buffer.
   * @param capacity The new buffer's capacity, in bytes
   * @return The new byte buffer
   * @throws IllegalArgumentException If the `capacity` is a negative integer
   */
  public static ByteBuffer allocate(int capacity);

  /**
   * Wraps a byte array into a buffer.
   * @param array The array that will back the new buffer
   * @param offset The offset of the subarray to be used; must be non-negative and no larger than `array.length`. The new buffer's position will be set to this value.
   * @param length The length of the subarray to be used; must be non-negative and no larger than `array.length - offset`. The new buffer's limit will be set to `offset + length`.
   * @return The new byte buffer
   * @throws IndexOutOfBoundsException If the preconditions on the `offset` and `length` parameters do not hold
   */
  public static ByteBuffer wrap(byte[] array, int offset, int length);

  /**
   * Wraps a byte array into a buffer.
   * @param array The array that will back this buffer
   * @return The new byte buffer
   */
  public static ByteBuffer wrap(byte[] array);

  /**
   * Creates a new byte buffer whose content is a shared subsequence of this buffer's content.
   * @return The new byte buffer
   */
  public ByteBuffer slice();

  /**
   * Creates a new byte buffer whose content is a shared subsequence of this buffer's content.
   * @param index The position in this buffer at which the content of the new buffer will start; must be non-negative and no larger than `limit()`
   * @param length The number of elements the new buffer will contain; must be non-negative and no larger than `limit() - index`
   * @return The new buffer
   * @throws IndexOutOfBoundsException If `index` is negative or greater than `limit()`, `length` is negative, or `length > limit() - index`
   */
  public ByteBuffer slice(int index, int length);

  /**
   * Creates a new byte buffer that shares this buffer's content.
   * @return The new byte buffer
   */
  public ByteBuffer duplicate();

  /**
   * Creates a new, read-only byte buffer that shares this buffer's content.
   * @return The new, read-only byte buffer
   */
  public ByteBuffer asReadOnlyBuffer();

  /**
   * Relative get method.
   * @return The byte at the buffer's current position
   * @throws BufferUnderflowException If the buffer's current position is not smaller than its limit
   */
  public byte get();

  /**
   * Relative put method (optional operation).
   * @param b The byte to be written
   * @return This buffer
   * @throws BufferOverflowException If this buffer's current position is not smaller than its limit
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public ByteBuffer put(byte b);

  /**
   * Absolute get method.
   * @param index The index from which the byte will be read
   * @return The byte at the given index
   * @throws IndexOutOfBoundsException If `index` is negative or not smaller than the buffer's limit
   */
  public byte get(int index);

  /**
   * Absolute put method (optional operation).
   * @param index The index at which the byte will be written
   * @param b The byte value to be written
   * @return This buffer
   * @throws IndexOutOfBoundsException If `index` is negative or not smaller than the buffer's limit
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public ByteBuffer put(int index, byte b);

  /**
   * Relative bulk get method.
   * @param dst The array into which bytes are to be written
   * @param offset The offset within the array of the first byte to be written; must be non-negative and no larger than `dst.length`
   * @param length The maximum number of bytes to be written to the given array; must be non-negative and no larger than `dst.length - offset`
   * @return This buffer
   * @throws BufferUnderflowException If there are fewer than `length` bytes remaining in this buffer
   * @throws IndexOutOfBoundsException If the preconditions on the `offset` and `length` parameters do not hold
   */
  public ByteBuffer get(byte[] dst, int offset, int length);

  /**
   * Relative bulk get method.
   * @param dst The destination array
   * @return This buffer
   * @throws BufferUnderflowException If there are fewer than `length` bytes remaining in this buffer
   */
  public ByteBuffer get(byte[] dst);

  /**
   * Absolute bulk get method.
   * @param index The index in this buffer from which the first byte will be read; must be non-negative and less than `limit()`
   * @param dst The destination array
   * @param offset The offset within the array of the first byte to be written; must be non-negative and less than `dst.length`
   * @param length The number of bytes to be written to the given array; must be non-negative and no larger than the smaller of `limit() - index` and `dst.length - offset`
   * @return This buffer
   * @throws IndexOutOfBoundsException If the preconditions on the `index`, `offset`, and `length` parameters do not hold
   */
  public ByteBuffer get(int index, byte[] dst, int offset, int length);

  /**
   * Absolute bulk get method.
   * @param index The index in this buffer from which the first byte will be read; must be non-negative and less than `limit()`
   * @param dst The destination array
   * @return This buffer
   * @throws IndexOutOfBoundsException If `index` is negative, not smaller than `limit()`, or `limit() - index < dst.length`
   */
  public ByteBuffer get(int index, byte[] dst);

  /**
   * Relative bulk put method (optional operation).
   * @param src The source buffer from which bytes are to be read; must not be this buffer
   * @return This buffer
   * @throws BufferOverflowException If there is insufficient space in this buffer for the remaining bytes in the source buffer
   * @throws IllegalArgumentException If the source buffer is this buffer
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public ByteBuffer put(ByteBuffer src);

  /**
   * Absolute bulk put method (optional operation).
   * @param index The index in this buffer at which the first byte will be written; must be non-negative and less than `limit()`
   * @param src The buffer from which bytes are to be read
   * @param offset The index within the source buffer of the first byte to be read; must be non-negative and less than `src.limit()`
   * @param length The number of bytes to be read from the given buffer; must be non-negative and no larger than the smaller of `limit() - index` and `src.limit() - offset`
   * @return This buffer
   * @throws IndexOutOfBoundsException If the preconditions on the `index`, `offset`, and `length` parameters do not hold
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public ByteBuffer put(int index, ByteBuffer src, int offset, int length);

  /**
   * Relative bulk put method (optional operation).
   * @param src The array from which bytes are to be read
   * @param offset The offset within the array of the first byte to be read; must be non-negative and no larger than `src.length`
   * @param length The number of bytes to be read from the given array; must be non-negative and no larger than `src.length - offset`
   * @return This buffer
   * @throws BufferOverflowException If there is insufficient space in this buffer
   * @throws IndexOutOfBoundsException If the preconditions on the `offset` and `length` parameters do not hold
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public ByteBuffer put(byte[] src, int offset, int length);

  /**
   * Relative bulk put method (optional operation).
   * @param src The source array
   * @return This buffer
   * @throws BufferOverflowException If there is insufficient space in this buffer
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public ByteBuffer put(byte[] src);

  /**
   * Absolute bulk put method (optional operation).
   * @param index The index in this buffer at which the first byte will be written; must be non-negative and less than `limit()`
   * @param src The array from which bytes are to be read
   * @param offset The offset within the array of the first byte to be read; must be non-negative and less than `src.length`
   * @param length The number of bytes to be read from the given array; must be non-negative and no larger than the smaller of `limit() - index` and `src.length - offset`
   * @return This buffer
   * @throws IndexOutOfBoundsException If the preconditions on the `index`, `offset`, and `length` parameters do not hold
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public ByteBuffer put(int index, byte[] src, int offset, int length);

  /**
   * Absolute bulk put method (optional operation).
   * @param index The index in this buffer at which the first byte will be written; must be non-negative and less than `limit()`
   * @param src The array from which bytes are to be read
   * @return This buffer
   * @throws IndexOutOfBoundsException If `index` is negative, not smaller than `limit()`, or `limit() - index < src.length`
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public ByteBuffer put(int index, byte[] src);

  /**
   * Tells whether or not this buffer is backed by an accessible byte array.
   * @return `true` if, and only if, this buffer is backed by an array and is not read-only
   */
  public boolean hasArray();

  /**
   * Returns the byte array that backs this buffer (optional operation).
   * @return The array that backs this buffer
   * @throws ReadOnlyBufferException If this buffer is backed by an array but is read-only
   * @throws UnsupportedOperationException If this buffer is not backed by an accessible array
   */
  public byte[] array();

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
  public ByteBuffer position(int newPosition);

  /**
   * Sets this buffer's limit.
   * @param newLimit The new limit value; must be non-negative and no larger than this buffer's capacity
   * @return This buffer
   * @throws IllegalArgumentException If the preconditions on `newLimit` do not hold
   */
  public ByteBuffer limit(int newLimit);

  /**
   * Sets this buffer's mark at its position.
   * @return This buffer
   */
  public ByteBuffer mark();

  /**
   * Resets this buffer's position to the previously-marked position.
   * @return This buffer
   * @throws InvalidMarkException If the mark has not been set
   */
  public ByteBuffer reset();

  /**
   * Clears this buffer.
   * @return This buffer
   */
  public ByteBuffer clear();

  /**
   * Flips this buffer.
   * @return This buffer
   */
  public ByteBuffer flip();

  /**
   * Rewinds this buffer.
   * @return This buffer
   */
  public ByteBuffer rewind();

  /**
   * Compacts this buffer (optional operation).
   * @return This buffer
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public ByteBuffer compact();

  /**
   * Tells whether or not this byte buffer is direct.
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
  public int compareTo(ByteBuffer that);

  /**
   * Finds and returns the relative index of the first mismatch between this buffer and a given buffer.
   * @param that The byte buffer to be tested for a mismatch with this buffer
   * @return The relative index of the first mismatch between this and the given buffer, otherwise -1 if no mismatch.
   */
  public int mismatch(ByteBuffer that);

  /**
   * Retrieves this buffer's byte order.
   * @return This buffer's byte order
   */
  public ByteOrder order();

  /**
   * Modifies this buffer's byte order.
   * @param bo The new byte order, either `BIG_ENDIAN` or `LITTLE_ENDIAN`
   * @return This buffer
   */
  public ByteBuffer order(ByteOrder bo);

  /**
   * Returns the memory address, pointing to the byte at the given index, modulo the given unit size.
   * @param index The index to query for alignment offset, must be non-negative, no upper bounds check is performed
   * @param unitSize The unit size in bytes, must be a power of `2`
   * @return The indexed byte's memory address modulo the unit size
   * @throws IllegalArgumentException If the index is negative or the unit size is not a power of `2`
   * @throws UnsupportedOperationException If the buffer is non-direct, and `unitSize > 1`
   */
  public int alignmentOffset(int index, int unitSize);

  /**
   * Creates a new byte buffer whose content is a shared and aligned subsequence of this buffer's content.
   * @param unitSize The unit size in bytes, must be a power of `2`
   * @return The new byte buffer
   * @throws IllegalArgumentException If the unit size not a power of `2`
   * @throws UnsupportedOperationException If the buffer is non-direct, and `unitSize > 1`
   */
  public ByteBuffer alignedSlice(int unitSize);

  /**
   * Relative get method for reading a char value.
   * @return The char value at the buffer's current position
   * @throws BufferUnderflowException If there are fewer than two bytes remaining in this buffer
   */
  public char getChar();

  /**
   * Relative put method for writing a char value (optional operation).
   * @param value The char value to be written
   * @return This buffer
   * @throws BufferOverflowException If there are fewer than two bytes remaining in this buffer
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public ByteBuffer putChar(char value);

  /**
   * Absolute get method for reading a char value.
   * @param index The index from which the bytes will be read
   * @return The char value at the given index
   * @throws IndexOutOfBoundsException If `index` is negative or not smaller than the buffer's limit, minus one
   */
  public char getChar(int index);

  /**
   * Absolute put method for writing a char value (optional operation).
   * @param index The index at which the bytes will be written
   * @param value The char value to be written
   * @return This buffer
   * @throws IndexOutOfBoundsException If `index` is negative or not smaller than the buffer's limit, minus one
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public ByteBuffer putChar(int index, char value);

  /**
   * Creates a view of this byte buffer as a char buffer.
   * @return A new char buffer
   */
  public CharBuffer asCharBuffer();

  /**
   * Relative get method for reading a short value.
   * @return The short value at the buffer's current position
   * @throws BufferUnderflowException If there are fewer than two bytes remaining in this buffer
   */
  public short getShort();

  /**
   * Relative put method for writing a short value (optional operation).
   * @param value The short value to be written
   * @return This buffer
   * @throws BufferOverflowException If there are fewer than two bytes remaining in this buffer
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public ByteBuffer putShort(short value);

  /**
   * Absolute get method for reading a short value.
   * @param index The index from which the bytes will be read
   * @return The short value at the given index
   * @throws IndexOutOfBoundsException If `index` is negative or not smaller than the buffer's limit, minus one
   */
  public short getShort(int index);

  /**
   * Absolute put method for writing a short value (optional operation).
   * @param index The index at which the bytes will be written
   * @param value The short value to be written
   * @return This buffer
   * @throws IndexOutOfBoundsException If `index` is negative or not smaller than the buffer's limit, minus one
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public ByteBuffer putShort(int index, short value);

  /**
   * Creates a view of this byte buffer as a short buffer.
   * @return A new short buffer
   */
  public ShortBuffer asShortBuffer();

  /**
   * Relative get method for reading an int value.
   * @return The int value at the buffer's current position
   * @throws BufferUnderflowException If there are fewer than four bytes remaining in this buffer
   */
  public int getInt();

  /**
   * Relative put method for writing an int value (optional operation).
   * @param value The int value to be written
   * @return This buffer
   * @throws BufferOverflowException If there are fewer than four bytes remaining in this buffer
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public ByteBuffer putInt(int value);

  /**
   * Absolute get method for reading an int value.
   * @param index The index from which the bytes will be read
   * @return The int value at the given index
   * @throws IndexOutOfBoundsException If `index` is negative or not smaller than the buffer's limit, minus three
   */
  public int getInt(int index);

  /**
   * Absolute put method for writing an int value (optional operation).
   * @param index The index at which the bytes will be written
   * @param value The int value to be written
   * @return This buffer
   * @throws IndexOutOfBoundsException If `index` is negative or not smaller than the buffer's limit, minus three
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public ByteBuffer putInt(int index, int value);

  /**
   * Creates a view of this byte buffer as an int buffer.
   * @return A new int buffer
   */
  public IntBuffer asIntBuffer();

  /**
   * Relative get method for reading a long value.
   * @return The long value at the buffer's current position
   * @throws BufferUnderflowException If there are fewer than eight bytes remaining in this buffer
   */
  public long getLong();

  /**
   * Relative put method for writing a long value (optional operation).
   * @param value The long value to be written
   * @return This buffer
   * @throws BufferOverflowException If there are fewer than eight bytes remaining in this buffer
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public ByteBuffer putLong(long value);

  /**
   * Absolute get method for reading a long value.
   * @param index The index from which the bytes will be read
   * @return The long value at the given index
   * @throws IndexOutOfBoundsException If `index` is negative or not smaller than the buffer's limit, minus seven
   */
  public long getLong(int index);

  /**
   * Absolute put method for writing a long value (optional operation).
   * @param index The index at which the bytes will be written
   * @param value The long value to be written
   * @return This buffer
   * @throws IndexOutOfBoundsException If `index` is negative or not smaller than the buffer's limit, minus seven
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public ByteBuffer putLong(int index, long value);

  /**
   * Creates a view of this byte buffer as a long buffer.
   * @return A new long buffer
   */
  public LongBuffer asLongBuffer();

  /**
   * Relative get method for reading a float value.
   * @return The float value at the buffer's current position
   * @throws BufferUnderflowException If there are fewer than four bytes remaining in this buffer
   */
  public float getFloat();

  /**
   * Relative put method for writing a float value (optional operation).
   * @param value The float value to be written
   * @return This buffer
   * @throws BufferOverflowException If there are fewer than four bytes remaining in this buffer
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public ByteBuffer putFloat(float value);

  /**
   * Absolute get method for reading a float value.
   * @param index The index from which the bytes will be read
   * @return The float value at the given index
   * @throws IndexOutOfBoundsException If `index` is negative or not smaller than the buffer's limit, minus three
   */
  public float getFloat(int index);

  /**
   * Absolute put method for writing a float value (optional operation).
   * @param index The index at which the bytes will be written
   * @param value The float value to be written
   * @return This buffer
   * @throws IndexOutOfBoundsException If `index` is negative or not smaller than the buffer's limit, minus three
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public ByteBuffer putFloat(int index, float value);

  /**
   * Creates a view of this byte buffer as a float buffer.
   * @return A new float buffer
   */
  public FloatBuffer asFloatBuffer();

  /**
   * Relative get method for reading a double value.
   * @return The double value at the buffer's current position
   * @throws BufferUnderflowException If there are fewer than eight bytes remaining in this buffer
   */
  public double getDouble();

  /**
   * Relative put method for writing a double value (optional operation).
   * @param value The double value to be written
   * @return This buffer
   * @throws BufferOverflowException If there are fewer than eight bytes remaining in this buffer
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public ByteBuffer putDouble(double value);

  /**
   * Absolute get method for reading a double value.
   * @param index The index from which the bytes will be read
   * @return The double value at the given index
   * @throws IndexOutOfBoundsException If `index` is negative or not smaller than the buffer's limit, minus seven
   */
  public double getDouble(int index);

  /**
   * Absolute put method for writing a double value (optional operation).
   * @param index The index at which the bytes will be written
   * @param value The double value to be written
   * @return This buffer
   * @throws IndexOutOfBoundsException If `index` is negative or not smaller than the buffer's limit, minus seven
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public ByteBuffer putDouble(int index, double value);

  /**
   * Creates a view of this byte buffer as a double buffer.
   * @return A new double buffer
   */
  public DoubleBuffer asDoubleBuffer();
}
