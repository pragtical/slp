import java.nio.Buffer;

/**
 * A container for data of a specific primitive type.
 */
public class Buffer {

  /**
   * Returns this buffer's capacity.
   * @return The capacity of this buffer
   */
  public int capacity();

  /**
   * Returns this buffer's position.
   * @return The position of this buffer
   */
  public int position();

  /**
   * Sets this buffer's position.
   * @param newPosition The new position value; must be non-negative and no larger than the current limit
   * @return This buffer
   * @throws IllegalArgumentException If the preconditions on `newPosition` do not hold
   */
  public Buffer position(int newPosition);

  /**
   * Returns this buffer's limit.
   * @return The limit of this buffer
   */
  public int limit();

  /**
   * Sets this buffer's limit.
   * @param newLimit The new limit value; must be non-negative and no larger than this buffer's capacity
   * @return This buffer
   * @throws IllegalArgumentException If the preconditions on `newLimit` do not hold
   */
  public Buffer limit(int newLimit);

  /**
   * Sets this buffer's mark at its position.
   * @return This buffer
   */
  public Buffer mark();

  /**
   * Resets this buffer's position to the previously-marked position.
   * @return This buffer
   * @throws InvalidMarkException If the mark has not been set
   */
  public Buffer reset();

  /**
   * Clears this buffer.
   * @return This buffer
   */
  public Buffer clear();

  /**
   * Flips this buffer.
   * @return This buffer
   */
  public Buffer flip();

  /**
   * Rewinds this buffer.
   * @return This buffer
   */
  public Buffer rewind();

  /**
   * Returns the number of elements between the current position and the limit.
   * @return The number of elements remaining in this buffer
   */
  public int remaining();

  /**
   * Tells whether there are any elements between the current position and the limit.
   * @return `true` if, and only if, there is at least one element remaining in this buffer
   */
  public boolean hasRemaining();

  /**
   * Tells whether or not this buffer is read-only.
   * @return `true` if, and only if, this buffer is read-only
   */
  public boolean isReadOnly();

  /**
   * Tells whether or not this buffer is backed by an accessible array.
   * @return `true` if, and only if, this buffer is backed by an array and is not read-only
   */
  public boolean hasArray();

  /**
   * Returns the array that backs this buffer (optional operation).
   * @return The array that backs this buffer
   * @throws ReadOnlyBufferException If this buffer is backed by an array but is read-only
   * @throws UnsupportedOperationException If this buffer is not backed by an accessible array
   */
  public Object array();

  /**
   * Returns the offset within this buffer's backing array of the first element of the buffer (optional operation).
   * @return The offset within this buffer's array of the first element of the buffer
   * @throws ReadOnlyBufferException If this buffer is backed by an array but is read-only
   * @throws UnsupportedOperationException If this buffer is not backed by an accessible array
   */
  public int arrayOffset();

  /**
   * Tells whether or not this buffer is direct.
   * @return `true` if, and only if, this buffer is direct
   */
  public boolean isDirect();

  /**
   * Creates a new buffer whose content is a shared subsequence of this buffer's content.
   * @return The new buffer
   */
  public Buffer slice();

  /**
   * Creates a new buffer whose content is a shared subsequence of this buffer's content.
   * @param index The position in this buffer at which the content of the new buffer will start; must be non-negative and no larger than `limit()`
   * @param length The number of elements the new buffer will contain; must be non-negative and no larger than `limit() - index`
   * @return The new buffer
   * @throws IndexOutOfBoundsException If `index` is negative or greater than `limit()`, `length` is negative, or `length > limit() - index`
   */
  public Buffer slice(int index, int length);

  /**
   * Creates a new buffer that shares this buffer's content.
   * @return The new buffer
   */
  public Buffer duplicate();
}
