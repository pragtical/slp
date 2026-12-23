import java.nio.channels.SeekableByteChannel;

/**
 * A byte channel that maintains a current position and allows the position to be changed.
 */
public interface SeekableByteChannel extends ByteChannel {

  /**
   * Reads a sequence of bytes from this channel into the given buffer.
   */
  public int read(ByteBuffer dst);

  /**
   * Writes a sequence of bytes to this channel from the given buffer.
   */
  public int write(ByteBuffer src);

  /**
   * Returns this channel's position.
   * @return This channel's position, a non-negative integer counting the number of bytes from the beginning of the entity to the current position
   * @throws ClosedChannelException If this channel is closed
   * @throws IOException If some other I/O error occurs
   */
  public long position();

  /**
   * Sets this channel's position.
   * @param newPosition The new position, a non-negative integer counting the number of bytes from the beginning of the entity
   * @return This channel
   * @throws ClosedChannelException If this channel is closed
   * @throws IllegalArgumentException If the new position is negative
   * @throws IOException If some other I/O error occurs
   */
  public SeekableByteChannel position(long newPosition);

  /**
   * Returns the current size of entity to which this channel is connected.
   * @return The current size, measured in bytes
   * @throws ClosedChannelException If this channel is closed
   * @throws IOException If some other I/O error occurs
   */
  public long size();

  /**
   * Truncates the entity, to which this channel is connected, to the given size.
   * @param size The new size, a non-negative byte count
   * @return This channel
   * @throws NonWritableChannelException If this channel was not opened for writing
   * @throws ClosedChannelException If this channel is closed
   * @throws IllegalArgumentException If the new size is negative
   * @throws IOException If some other I/O error occurs
   */
  public SeekableByteChannel truncate(long size);
}
