import java.nio.channels.AsynchronousSocketChannel;

/**
 * An asynchronous channel for stream-oriented connecting sockets.
 */
public class AsynchronousSocketChannel extends AsynchronousByteChannel, NetworkChannel {

  /**
   * Returns the provider that created this channel.
   * @return The provider that created this channel
   */
  public AsynchronousChannelProvider provider();

  /**
   * Opens an asynchronous socket channel.
   * @param group The group to which the newly constructed channel should be bound, or `null` for the default group
   * @return A new asynchronous socket channel
   * @throws ShutdownChannelGroupException If the channel group is shutdown
   * @throws IOException If an I/O error occurs
   */
  public static AsynchronousSocketChannel open(AsynchronousChannelGroup group);

  /**
   * Opens an asynchronous socket channel.
   * @return A new asynchronous socket channel
   * @throws IOException If an I/O error occurs
   */
  public static AsynchronousSocketChannel open();

  /**
   * Binds the channel's socket to a local address.
   * @param local The address to bind the socket, or `null` to bind the socket to an automatically assigned socket address
   * @return This channel
   * @throws AlreadyBoundException If the socket is already bound
   * @throws UnsupportedAddressTypeException If the type of the given address is not supported
   * @throws ClosedChannelException If the channel is closed
   * @throws IOException If some other I/O error occurs
   */
  public AsynchronousSocketChannel bind(SocketAddress local);

  /**
   * Sets the value of a socket option.
   * @param name The socket option
   * @param value The value of the socket option. A value of `null` may be a valid value for some socket options.
   * @return This channel
   * @throws UnsupportedOperationException If the socket option is not supported by this channel
   * @throws IllegalArgumentException If the value is not a valid value for this socket option
   * @throws ClosedChannelException If this channel is closed
   * @throws IOException If an I/O error occurs
   */
  public AsynchronousSocketChannel setOption(SocketOption<T> name, T value);

  /**
   * Shutdown the connection for reading without closing the channel.
   * @return The channel
   * @throws NotYetConnectedException If this channel is not yet connected
   * @throws ClosedChannelException If this channel is closed
   * @throws IOException If some other I/O error occurs
   */
  public AsynchronousSocketChannel shutdownInput();

  /**
   * Shutdown the connection for writing without closing the channel.
   * @return The channel
   * @throws NotYetConnectedException If this channel is not yet connected
   * @throws ClosedChannelException If this channel is closed
   * @throws IOException If some other I/O error occurs
   */
  public AsynchronousSocketChannel shutdownOutput();

  /**
   * Returns the remote address to which this channel's socket is connected.
   * @return The remote address; `null` if the channel's socket is not connected
   * @throws ClosedChannelException If the channel is closed
   * @throws IOException If an I/O error occurs
   */
  public SocketAddress getRemoteAddress();

  /**
   * Connects this channel.
   * @param remote The remote address to which this channel is to be connected
   * @param attachment The object to attach to the I/O operation; can be `null`
   * @param handler The handler for consuming the result
   * @throws UnresolvedAddressException If the given remote address is not fully resolved
   * @throws UnsupportedAddressTypeException If the type of the given remote address is not supported
   * @throws AlreadyConnectedException If this channel is already connected
   * @throws ConnectionPendingException If a connection operation is already in progress on this channel
   * @throws ShutdownChannelGroupException If the channel group has terminated
   */
  public void connect(SocketAddress remote, A attachment, CompletionHandler<Void, ? super A> handler);

  /**
   * Connects this channel.
   * @param remote The remote address to which this channel is to be connected
   * @return A `Future` object representing the pending result
   * @throws UnresolvedAddressException If the given remote address is not fully resolved
   * @throws UnsupportedAddressTypeException If the type of the given remote address is not supported
   * @throws AlreadyConnectedException If this channel is already connected
   * @throws ConnectionPendingException If a connection operation is already in progress on this channel
   */
  public Future<Void> connect(SocketAddress remote);

  /**
   * Reads a sequence of bytes from this channel into the given buffer.
   * @param dst The buffer into which bytes are to be transferred
   * @param timeout The maximum time for the I/O operation to complete
   * @param unit The time unit of the `timeout` argument
   * @param attachment The object to attach to the I/O operation; can be `null`
   * @param handler The handler for consuming the result
   * @throws IllegalArgumentException If the buffer is read-only or a view of a `MemorySegment` allocated from a `thread-confined arena`
   * @throws ReadPendingException If a read operation is already in progress on this channel
   * @throws NotYetConnectedException If this channel is not yet connected
   * @throws ShutdownChannelGroupException If the channel group has terminated
   */
  public void read(ByteBuffer dst, long timeout, TimeUnit unit, A attachment, CompletionHandler<Integer, ? super A> handler);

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
   * Reads a sequence of bytes from this channel into a subsequence of the given buffers.
   * @param dsts The buffers into which bytes are to be transferred
   * @param offset The offset within the buffer array of the first buffer into which bytes are to be transferred; must be non-negative and no larger than `dsts.length`
   * @param length The maximum number of buffers to be accessed; must be non-negative and no larger than `dsts.length - offset`
   * @param timeout The maximum time for the I/O operation to complete
   * @param unit The time unit of the `timeout` argument
   * @param attachment The object to attach to the I/O operation; can be `null`
   * @param handler The handler for consuming the result
   * @throws IndexOutOfBoundsException If the pre-conditions for the `offset` and `length` parameter aren't met
   * @throws IllegalArgumentException If any of the buffers is read-only or a view of a `MemorySegment` allocated from a `thread-confined arena`
   * @throws ReadPendingException If a read operation is already in progress on this channel
   * @throws NotYetConnectedException If this channel is not yet connected
   * @throws ShutdownChannelGroupException If the channel group has terminated
   */
  public void read(ByteBuffer[] dsts, int offset, int length, long timeout, TimeUnit unit, A attachment, CompletionHandler<Long, ? super A> handler);

  /**
   * Writes a sequence of bytes to this channel from the given buffer.
   * @param src The buffer from which bytes are to be retrieved
   * @param timeout The maximum time for the I/O operation to complete
   * @param unit The time unit of the `timeout` argument
   * @param attachment The object to attach to the I/O operation; can be `null`
   * @param handler The handler for consuming the result
   * @throws IllegalArgumentException If the buffer is a view of a `MemorySegment` allocated from a `thread-confined arena`
   * @throws WritePendingException If a write operation is already in progress on this channel
   * @throws NotYetConnectedException If this channel is not yet connected
   * @throws ShutdownChannelGroupException If the channel group has terminated
   */
  public void write(ByteBuffer src, long timeout, TimeUnit unit, A attachment, CompletionHandler<Integer, ? super A> handler);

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

  /**
   * Writes a sequence of bytes to this channel from a subsequence of the given buffers.
   * @param srcs The buffers from which bytes are to be retrieved
   * @param offset The offset within the buffer array of the first buffer from which bytes are to be retrieved; must be non-negative and no larger than `srcs.length`
   * @param length The maximum number of buffers to be accessed; must be non-negative and no larger than `srcs.length - offset`
   * @param timeout The maximum time for the I/O operation to complete
   * @param unit The time unit of the `timeout` argument
   * @param attachment The object to attach to the I/O operation; can be `null`
   * @param handler The handler for consuming the result
   * @throws IllegalArgumentException If any of the buffers is a view of a `MemorySegment` allocated from a `thread-confined arena`
   * @throws IndexOutOfBoundsException If the pre-conditions for the `offset` and `length` parameter aren't met
   * @throws WritePendingException If a write operation is already in progress on this channel
   * @throws NotYetConnectedException If this channel is not yet connected
   * @throws ShutdownChannelGroupException If the channel group has terminated
   */
  public void write(ByteBuffer[] srcs, int offset, int length, long timeout, TimeUnit unit, A attachment, CompletionHandler<Long, ? super A> handler);

  /**
   * Returns the socket address that this channel's socket is bound to.
   * @return The socket address that the socket is bound to, or `null` if the channel's socket is not bound
   * @throws ClosedChannelException If the channel is closed
   * @throws IOException If an I/O error occurs
   */
  public SocketAddress getLocalAddress();
}
