import java.nio.channels.SocketChannel;

/**
 * A selectable channel for stream-oriented connecting sockets.
 */
public class SocketChannel extends AbstractSelectableChannel, ByteChannel, ScatteringByteChannel, GatheringByteChannel, NetworkChannel {

  /**
   * Opens a socket channel for an Internet protocol socket.
   * @return A new socket channel
   * @throws IOException If an I/O error occurs
   */
  public static SocketChannel open();

  /**
   * Opens a socket channel.
   * @param family The protocol family
   * @return A new socket channel
   * @throws UnsupportedOperationException If the specified protocol family is not supported. For example, suppose the parameter is specified as `StandardProtocolFamily.INET6` but IPv6 is not enabled on the platform.
   * @throws IOException If an I/O error occurs
   */
  public static SocketChannel open(ProtocolFamily family);

  /**
   * Opens a socket channel and connects it to a remote address.
   * @param remote The remote address to which the new channel is to be connected
   * @return A new, and connected, socket channel
   * @throws AsynchronousCloseException If another thread closes this channel while the connect operation is in progress
   * @throws ClosedByInterruptException If another thread interrupts the current thread while the connect operation is in progress, thereby closing the channel and setting the current thread's interrupted status
   * @throws UnresolvedAddressException If the given remote address is an InetSocketAddress that is not fully resolved
   * @throws UnsupportedAddressTypeException If the type of the given remote address is not supported
   * @throws IOException If some other I/O error occurs
   */
  public static SocketChannel open(SocketAddress remote);

  /**
   * Returns an operation set identifying this channel's supported operations.
   * @return The valid-operation set
   */
  public int validOps();

  /**
   * Binds the channel's socket to a local address.
   * @param local The address to bind the socket, or `null` to bind the socket to an automatically assigned socket address
   * @return This channel
   * @throws ConnectionPendingException If a non-blocking connect operation is already in progress on this channel
   */
  public SocketChannel bind(SocketAddress local);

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
  public SocketChannel setOption(SocketOption<T> name, T value);

  /**
   * Shutdown the connection for reading without closing the channel.
   * @return The channel
   * @throws NotYetConnectedException If this channel is not yet connected
   * @throws ClosedChannelException If this channel is closed
   * @throws IOException If some other I/O error occurs
   */
  public SocketChannel shutdownInput();

  /**
   * Shutdown the connection for writing without closing the channel.
   * @return The channel
   * @throws NotYetConnectedException If this channel is not yet connected
   * @throws ClosedChannelException If this channel is closed
   * @throws IOException If some other I/O error occurs
   */
  public SocketChannel shutdownOutput();

  /**
   * Retrieves a socket associated with this channel.
   * @return A socket associated with this channel
   * @throws UnsupportedOperationException If the channel's socket is not an Internet protocol socket
   */
  public Socket socket();

  /**
   * Tells whether or not this channel's network socket is connected.
   * @return `true` if, and only if, this channel's network socket is `open` and connected
   */
  public boolean isConnected();

  /**
   * Tells whether or not a connection operation is in progress on this channel.
   * @return `true` if, and only if, a connection operation has been initiated on this channel but not yet completed by invoking the `finishConnect` method
   */
  public boolean isConnectionPending();

  /**
   * Connects this channel's socket.
   * @param remote The remote address to which this channel is to be connected
   * @return `true` if a connection was established, `false` if this channel is in non-blocking mode and the connection operation is in progress
   * @throws AlreadyConnectedException If this channel is already connected
   * @throws ConnectionPendingException If a non-blocking connection operation is already in progress on this channel
   * @throws ClosedChannelException If this channel is closed
   * @throws AsynchronousCloseException If another thread closes this channel while the connect operation is in progress
   * @throws ClosedByInterruptException If another thread interrupts the current thread while the connect operation is in progress, thereby closing the channel and setting the current thread's interrupted status
   * @throws UnresolvedAddressException If the given remote address is an InetSocketAddress that is not fully resolved
   * @throws UnsupportedAddressTypeException If the type of the given remote address is not supported
   * @throws IOException If some other I/O error occurs
   */
  public boolean connect(SocketAddress remote);

  /**
   * Finishes the process of connecting a socket channel.
   * @return `true` if, and only if, this channel's socket is now connected
   * @throws NoConnectionPendingException If this channel is not connected and a connection operation has not been initiated
   * @throws ClosedChannelException If this channel is closed
   * @throws AsynchronousCloseException If another thread closes this channel while the connect operation is in progress
   * @throws ClosedByInterruptException If another thread interrupts the current thread while the connect operation is in progress, thereby closing the channel and setting the current thread's interrupted status
   * @throws IOException If some other I/O error occurs
   */
  public boolean finishConnect();

  /**
   * Returns the remote address to which this channel's socket is connected.
   * @return The remote address; `null` if the channel's socket is not connected
   * @throws ClosedChannelException If the channel is closed
   * @throws IOException If an I/O error occurs
   */
  public SocketAddress getRemoteAddress();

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

  /**
   * Writes a sequence of bytes to this channel from the given buffer.
   * @param src The buffer from which bytes are to be retrieved
   * @return The number of bytes written, possibly zero
   * @throws NonWritableChannelException If this channel was not opened for writing
   * @throws ClosedChannelException If this channel is closed
   * @throws AsynchronousCloseException If another thread closes this channel while the write operation is in progress
   * @throws ClosedByInterruptException If another thread interrupts the current thread while the write operation is in progress, thereby closing the channel and setting the current thread's interrupted status
   * @throws IOException If some other I/O error occurs
   */
  public int write(ByteBuffer src);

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

  /**
   * Returns the socket address that this channel's socket is bound to.
   * @return The socket address that the socket is bound to, or `null` if the channel's socket is not bound
   * @throws ClosedChannelException If the channel is closed
   * @throws IOException If an I/O error occurs
   */
  public SocketAddress getLocalAddress();
}
