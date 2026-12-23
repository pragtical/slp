import java.nio.channels.ScatteringByteChannel;

/**
 * A channel that can read bytes into a sequence of buffers.
 */
public interface ScatteringByteChannel extends ReadableByteChannel {

  /**
   * Reads a sequence of bytes from this channel into a subsequence of the given buffers.
   * @param dsts The buffers into which bytes are to be transferred
   * @param offset The offset within the buffer array of the first buffer into which bytes are to be transferred; must be non-negative and no larger than `dsts.length`
   * @param length The maximum number of buffers to be accessed; must be non-negative and no larger than `dsts.length` - `offset`
   * @return The number of bytes read, possibly zero, or `-1` if the channel has reached end-of-stream
   * @throws IndexOutOfBoundsException If the preconditions on the `offset` and `length` parameters do not hold
   * @throws IllegalArgumentException If any of the buffers is read-only
   * @throws NonReadableChannelException If this channel was not opened for reading
   * @throws ClosedChannelException If this channel is closed
   * @throws AsynchronousCloseException If another thread closes this channel while the read operation is in progress
   * @throws ClosedByInterruptException If another thread interrupts the current thread while the read operation is in progress, thereby closing the channel and setting the current thread's interrupted status
   * @throws IOException If some other I/O error occurs
   */
  public long read(ByteBuffer[] dsts, int offset, int length);

  /**
   * Reads a sequence of bytes from this channel into the given buffers.
   * @param dsts The buffers into which bytes are to be transferred
   * @return The number of bytes read, possibly zero, or `-1` if the channel has reached end-of-stream
   * @throws IllegalArgumentException If any of the buffers is read-only
   * @throws NonReadableChannelException If this channel was not opened for reading
   * @throws ClosedChannelException If this channel is closed
   * @throws AsynchronousCloseException If another thread closes this channel while the read operation is in progress
   * @throws ClosedByInterruptException If another thread interrupts the current thread while the read operation is in progress, thereby closing the channel and setting the current thread's interrupted status
   * @throws IOException If some other I/O error occurs
   */
  public long read(ByteBuffer[] dsts);
}
