import java.nio.channels.ReadableByteChannel;

/**
 * A channel that can read bytes.
 */
public interface ReadableByteChannel extends Channel {

  /**
   * Reads a sequence of bytes from this channel into the given buffer.
   * @param dst The buffer into which bytes are to be transferred
   * @return The number of bytes read, possibly zero, or `-1` if the channel has reached end-of-stream
   * @throws IllegalArgumentException If the buffer is read-only
   * @throws NonReadableChannelException If this channel was not opened for reading
   * @throws ClosedChannelException If this channel is closed
   * @throws AsynchronousCloseException If another thread closes this channel while the read operation is in progress
   * @throws ClosedByInterruptException If another thread interrupts the current thread while the read operation is in progress, thereby closing the channel and setting the current thread's interrupted status
   * @throws IOException If some other I/O error occurs
   */
  public int read(ByteBuffer dst);
}
