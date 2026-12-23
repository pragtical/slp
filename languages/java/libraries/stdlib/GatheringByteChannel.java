import java.nio.channels.GatheringByteChannel;

/**
 * A channel that can write bytes from a sequence of buffers.
 */
public interface GatheringByteChannel extends WritableByteChannel {

  /**
   * Writes a sequence of bytes to this channel from a subsequence of the given buffers.
   * @param srcs The buffers from which bytes are to be retrieved
   * @param offset The offset within the buffer array of the first buffer from which bytes are to be retrieved; must be non-negative and no larger than `srcs.length`
   * @param length The maximum number of buffers to be accessed; must be non-negative and no larger than `srcs.length` - `offset`
   * @return The number of bytes written, possibly zero
   * @throws IndexOutOfBoundsException If the preconditions on the `offset` and `length` parameters do not hold
   * @throws NonWritableChannelException If this channel was not opened for writing
   * @throws ClosedChannelException If this channel is closed
   * @throws AsynchronousCloseException If another thread closes this channel while the write operation is in progress
   * @throws ClosedByInterruptException If another thread interrupts the current thread while the write operation is in progress, thereby closing the channel and setting the current thread's interrupted status
   * @throws IOException If some other I/O error occurs
   */
  public long write(ByteBuffer[] srcs, int offset, int length);

  /**
   * Writes a sequence of bytes to this channel from the given buffers.
   * @param srcs The buffers from which bytes are to be retrieved
   * @return The number of bytes written, possibly zero
   * @throws NonWritableChannelException If this channel was not opened for writing
   * @throws ClosedChannelException If this channel is closed
   * @throws AsynchronousCloseException If another thread closes this channel while the write operation is in progress
   * @throws ClosedByInterruptException If another thread interrupts the current thread while the write operation is in progress, thereby closing the channel and setting the current thread's interrupted status
   * @throws IOException If some other I/O error occurs
   */
  public long write(ByteBuffer[] srcs);
}
