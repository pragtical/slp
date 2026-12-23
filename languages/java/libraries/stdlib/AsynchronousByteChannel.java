import java.nio.channels.AsynchronousByteChannel;

/**
 * An asynchronous channel that can read and write bytes.
 */
public interface AsynchronousByteChannel extends AsynchronousChannel {

  /**
   * Reads a sequence of bytes from this channel into the given buffer.
   * @param dst The buffer into which bytes are to be transferred
   * @param attachment The object to attach to the I/O operation; can be `null`
   * @param handler The completion handler
   * @throws IllegalArgumentException If the buffer is read-only or a view of a `MemorySegment` allocated from a `thread-confined arena`
   * @throws ReadPendingException If the channel does not allow more than one read to be outstanding and a previous read has not completed
   * @throws ShutdownChannelGroupException If the channel is associated with a `group` that has terminated
   */
  public void read(ByteBuffer dst, A attachment, CompletionHandler<Integer, ? super A> handler);

  /**
   * Reads a sequence of bytes from this channel into the given buffer.
   * @param dst The buffer into which bytes are to be transferred
   * @return A Future representing the result of the operation
   * @throws IllegalArgumentException If the buffer is read-only or a view of a `MemorySegment` allocated from a `thread-confined arena`
   * @throws ReadPendingException If the channel does not allow more than one read to be outstanding and a previous read has not completed
   */
  public Future<Integer> read(ByteBuffer dst);

  /**
   * Writes a sequence of bytes to this channel from the given buffer.
   * @param src The buffer from which bytes are to be retrieved
   * @param attachment The object to attach to the I/O operation; can be `null`
   * @param handler The completion handler object
   * @throws IllegalArgumentException If the buffer is a view of a `MemorySegment` allocated from a `thread-confined arena`
   * @throws WritePendingException If the channel does not allow more than one write to be outstanding and a previous write has not completed
   * @throws ShutdownChannelGroupException If the channel is associated with a `group` that has terminated
   */
  public void write(ByteBuffer src, A attachment, CompletionHandler<Integer, ? super A> handler);

  /**
   * Writes a sequence of bytes to this channel from the given buffer.
   * @param src The buffer from which bytes are to be retrieved
   * @return A Future representing the result of the operation
   * @throws IllegalArgumentException If the buffer is a view of a `MemorySegment` allocated from a `thread-confined arena`
   * @throws WritePendingException If the channel does not allow more than one write to be outstanding and a previous write has not completed
   */
  public Future<Integer> write(ByteBuffer src);
}
