import java.nio.MappedByteBuffer;

/**
 * A direct byte buffer whose content is a memory-mapped region of a file.
 */
public class MappedByteBuffer extends ByteBuffer {

  /**
   * Tells whether or not this buffer's content is resident in physical memory.
   * @return `true` if it is likely that this buffer's content is resident in physical memory
   */
  public boolean isLoaded();

  /**
   * Loads this buffer's content into physical memory.
   * @return This buffer
   */
  public MappedByteBuffer load();

  /**
   * Forces any changes made to this buffer's content to be written to the storage device containing the mapped file.
   * @throws UncheckedIOException If an I/O error occurs writing the buffer's content to the storage device containing the mapped file
   * @return This buffer
   */
  public MappedByteBuffer force();

  /**
   * Forces any changes made to a region of this buffer's content to be written to the storage device containing the mapped file.
   * @param index The index of the first byte in the buffer region that is to be written back to storage; must be non-negative and less than `capacity()`
   * @param length The length of the region in bytes; must be non-negative and no larger than `capacity() - index`
   * @throws IndexOutOfBoundsException if the preconditions on the index and length do not hold.
   * @throws UncheckedIOException If an I/O error occurs writing the buffer's content to the storage device containing the mapped file
   * @return This buffer
   */
  public MappedByteBuffer force(int index, int length);

  /**
   * Sets this buffer's position.
   * @param newPosition The new position value; must be non-negative and no larger than the current limit
   * @return This buffer
   * @throws IllegalArgumentException If the preconditions on `newPosition` do not hold
   */
  public MappedByteBuffer position(int newPosition);

  /**
   * Sets this buffer's limit.
   * @param newLimit The new limit value; must be non-negative and no larger than this buffer's capacity
   * @return This buffer
   * @throws IllegalArgumentException If the preconditions on `newLimit` do not hold
   */
  public MappedByteBuffer limit(int newLimit);

  /**
   * Sets this buffer's mark at its position.
   * @return This buffer
   */
  public MappedByteBuffer mark();

  /**
   * Resets this buffer's position to the previously-marked position.
   * @return This buffer
   * @throws InvalidMarkException If the mark has not been set
   */
  public MappedByteBuffer reset();

  /**
   * Clears this buffer.
   * @return This buffer
   */
  public MappedByteBuffer clear();

  /**
   * Flips this buffer.
   * @return This buffer
   */
  public MappedByteBuffer flip();

  /**
   * Rewinds this buffer.
   * @return This buffer
   */
  public MappedByteBuffer rewind();

  /**
   * Creates a new byte buffer whose content is a shared subsequence of this buffer's content.
   * @return The new byte buffer
   */
  public MappedByteBuffer slice();

  /**
   * Creates a new byte buffer whose content is a shared subsequence of this buffer's content.
   * @param index The position in this buffer at which the content of the new buffer will start; must be non-negative and no larger than `limit()`
   * @param length The number of elements the new buffer will contain; must be non-negative and no larger than `limit() - index`
   * @return The new buffer
   * @throws IndexOutOfBoundsException If `index` is negative or greater than `limit()`, `length` is negative, or `length > limit() - index`
   */
  public MappedByteBuffer slice(int index, int length);

  /**
   * Creates a new byte buffer that shares this buffer's content.
   * @return The new byte buffer
   */
  public MappedByteBuffer duplicate();

  /**
   * Compacts this buffer (optional operation).
   * @return This buffer
   * @throws ReadOnlyBufferException If this buffer is read-only
   */
  public MappedByteBuffer compact();
}
