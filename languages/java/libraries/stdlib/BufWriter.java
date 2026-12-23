import java.lang.classfile.BufWriter;

/**
 * Advanced `class` file writing support for `AttributeMapper`s.
 */
public interface BufWriter {

  /**
   * Returns the constant pool builder associated with this buffer.
   */
  public ConstantPoolBuilder constantPool();

  /**
   * {@return whether the provided constant pool is index-compatible with the constant pool of this buffer}
   * @param other the other constant pool
   */
  public boolean canWriteDirect(ConstantPool other);

  /**
   * Ensures that the buffer has at least `freeBytes` bytes of free space in the end of the buffer.
   * @param freeBytes the number of bytes to reserve
   */
  public void reserveSpace(int freeBytes);

  /**
   * Writes a byte to the buffer.
   * @param x the value to truncate to a byte
   */
  public void writeU1(int x);

  /**
   * Writes 2 bytes, or a short, to the buffer.
   * @param x the value to truncate to a short
   */
  public void writeU2(int x);

  /**
   * Writes 4 bytes, or an int, to the buffer.
   * @param x the int value
   */
  public void writeInt(int x);

  /**
   * Writes a float value, of 4 bytes, to the buffer.
   * @param x the float value
   */
  public void writeFloat(float x);

  /**
   * Writes 8 bytes, or a long, to the buffer.
   * @param x the long value
   */
  public void writeLong(long x);

  /**
   * Writes a double value, of 8 bytes, to the buffer.
   * @param x the double value
   */
  public void writeDouble(double x);

  /**
   * Writes the contents of a byte array to the buffer.
   * @param arr the byte array
   */
  public void writeBytes(byte[] arr);

  /**
   * Writes a range of a byte array to the buffer.
   * @param arr the byte array
   * @param start the start offset of the range within the byte array
   * @param length the length of the range
   * @throws IndexOutOfBoundsException if range is outside the array bounds
   */
  public void writeBytes(byte[] arr, int start, int length);

  /**
   * Patches a previously written integer value.
   * @param offset the offset in this buffer at which to patch
   * @param size the size of the integer value being written, in bytes
   * @param value the integer value to be truncated
   * @throws IndexOutOfBoundsException if patched int is outside of bounds
   */
  public void patchInt(int offset, int size, int value);

  /**
   * Writes a multibyte value to the buffer.
   * @param intSize the size of the integer value being written, in bytes
   * @param intValue the value to be truncated
   */
  public void writeIntBytes(int intSize, long intValue);

  /**
   * Writes the index of the specified constant pool entry as a `u2`.
   * @param entry the constant pool entry
   * @throws IllegalArgumentException if the entry has invalid index
   */
  public void writeIndex(PoolEntry entry);

  /**
   * Writes the index of the specified constant pool entry, or the value `0` if the specified entry is `null`, as a `u2`.
   * @param entry the constant pool entry, may be `null`
   * @throws IllegalArgumentException if the entry is not `null` and has invalid index
   */
  public void writeIndexOrZero(PoolEntry entry);

  /**
   * Returns the number of bytes that have been written to the buffer.
   */
  public int size();
}
