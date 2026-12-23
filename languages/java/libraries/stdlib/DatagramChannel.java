import java.nio.channels.DatagramChannel;

/**
 * A selectable channel for datagram-oriented sockets.
 */
public class DatagramChannel extends AbstractSelectableChannel, ByteChannel, ScatteringByteChannel, GatheringByteChannel, MulticastChannel {

  /**
   * Opens a datagram channel.
   * @return A new datagram channel
   * @throws IOException If an I/O error occurs
   */
  public static DatagramChannel open();

  /**
   * Opens a datagram channel.
   * @param family The protocol family
   * @return A new datagram channel
   * @throws UnsupportedOperationException If the specified protocol family is not supported. For example, suppose the parameter is specified as `StandardProtocolFamily.INET6` but IPv6 is not enabled on the platform.
   * @throws IOException If an I/O error occurs
   */
  public static DatagramChannel open(ProtocolFamily family);

  /**
   * Returns an operation set identifying this channel's supported operations.
   * @return The valid-operation set
   */
  public int validOps();

  /**
   * Binds the channel's socket to a local address.
   * @param local The address to bind the socket, or `null` to bind the socket to an automatically assigned socket address
   * @return This channel
   * @throws AlreadyBoundException If the socket is already bound
   * @throws UnsupportedAddressTypeException If the type of the given address is not supported
   * @throws ClosedChannelException If the channel is closed
   * @throws IOException If some other I/O error occurs
   */
  public DatagramChannel bind(SocketAddress local);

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
  public DatagramChannel setOption(SocketOption<T> name, T value);

  /**
   * Retrieves a datagram socket associated with this channel.
   * @return A datagram socket associated with this channel
   */
  public DatagramSocket socket();

  /**
   * Tells whether or not this channel's socket is connected.
   * @return `true` if, and only if, this channel's socket is `open` and connected
   */
  public boolean isConnected();

  /**
   * Connects this channel's socket.
   * @param remote The remote address to which this channel is to be connected
   * @return This datagram channel
   * @throws AlreadyConnectedException If this channel is already connected
   * @throws ClosedChannelException If this channel is closed
   * @throws AsynchronousCloseException If another thread closes this channel while the connect operation is in progress
   * @throws ClosedByInterruptException If another thread interrupts the current thread while the connect operation is in progress, thereby closing the channel and setting the current thread's interrupted status
   * @throws UnresolvedAddressException If the given remote address is not fully resolved
   * @throws UnsupportedAddressTypeException If the type of the given remote address is not supported
   * @throws IOException If some other I/O error occurs
   */
  public DatagramChannel connect(SocketAddress remote);

  /**
   * Disconnects this channel's socket.
   * @return This datagram channel
   * @throws IOException If some other I/O error occurs
   */
  public DatagramChannel disconnect();

  /**
   * Returns the remote address to which this channel's socket is connected.
   * @return The remote address; `null` if the channel's socket is not connected
   * @throws ClosedChannelException If the channel is closed
   * @throws IOException If an I/O error occurs
   */
  public SocketAddress getRemoteAddress();

  /**
   * Receives a datagram via this channel.
   * @param dst The buffer into which the datagram is to be transferred
   * @return The datagram's source address, or `null` if this channel is in non-blocking mode and no datagram was immediately available
   * @throws IllegalArgumentException If the buffer is read-only
   * @throws ClosedChannelException If this channel is closed
   * @throws AsynchronousCloseException If another thread closes this channel while the read operation is in progress
   * @throws ClosedByInterruptException If another thread interrupts the current thread while the read operation is in progress, thereby closing the channel and setting the current thread's interrupted status
   * @throws IOException If some other I/O error occurs
   */
  public SocketAddress receive(ByteBuffer dst);

  /**
   * Sends a datagram via this channel.
   * @param src The buffer containing the datagram to be sent
   * @param target The address to which the datagram is to be sent
   * @throws AlreadyConnectedException If this channel is connected to a different address from that specified by `target`
   * @throws ClosedChannelException If this channel is closed
   * @throws AsynchronousCloseException If another thread closes this channel while the read operation is in progress
   * @throws ClosedByInterruptException If another thread interrupts the current thread while the read operation is in progress, thereby closing the channel and setting the current thread's interrupted status
   * @throws UnresolvedAddressException If the given remote address is not fully resolved
   * @throws UnsupportedAddressTypeException If the type of the given remote address is not supported
   * @throws IOException If some other I/O error occurs
   */
  public int send(ByteBuffer src, SocketAddress target);

  /**
   * Reads a datagram from this channel.
   * @throws NotYetConnectedException If this channel's socket is not connected
   */
  public int read(ByteBuffer dst);

  /**
   * Reads a datagram from this channel.
   * @throws NotYetConnectedException If this channel's socket is not connected
   */
  public long read(ByteBuffer[] dsts, int offset, int length);

  /**
   * Reads a datagram from this channel.
   * @throws NotYetConnectedException If this channel's socket is not connected
   */
  public long read(ByteBuffer[] dsts);

  /**
   * Writes a datagram to this channel.
   * @throws NotYetConnectedException If this channel's socket is not connected
   */
  public int write(ByteBuffer src);

  /**
   * Writes a datagram to this channel.
   * @throws NotYetConnectedException If this channel's socket is not connected
   */
  public long write(ByteBuffer[] srcs, int offset, int length);

  /**
   * Writes a datagram to this channel.
   * @throws NotYetConnectedException If this channel's socket is not connected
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
