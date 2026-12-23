import java.nio.channels.ServerSocketChannel;

/**
 * A selectable channel for stream-oriented listening sockets.
 */
public class ServerSocketChannel extends AbstractSelectableChannel, NetworkChannel {

  /**
   * Opens a server-socket channel for an Internet protocol socket.
   * @return A new socket channel
   * @throws IOException If an I/O error occurs
   */
  public static ServerSocketChannel open();

  /**
   * Opens a server-socket channel.
   * @param family The protocol family
   * @return A new socket channel
   * @throws UnsupportedOperationException If the specified protocol family is not supported. For example, suppose the parameter is specified as `StandardProtocolFamily.INET6` but IPv6 is not enabled on the platform.
   * @throws IOException If an I/O error occurs
   */
  public static ServerSocketChannel open(ProtocolFamily family);

  /**
   * Returns an operation set identifying this channel's supported operations.
   * @return The valid-operation set
   */
  public int validOps();

  /**
   * Binds the channel's socket to a local address and configures the socket to listen for connections.
   * @param local The local address to bind the socket, or `null` to bind to an automatically assigned socket address
   * @return This channel
   */
  public ServerSocketChannel bind(SocketAddress local);

  /**
   * Binds the channel's socket to a local address and configures the socket to listen for connections.
   * @param local The address to bind the socket, or `null` to bind to an automatically assigned socket address
   * @param backlog The maximum number of pending connections
   * @return This channel
   * @throws AlreadyBoundException If the socket is already bound
   * @throws UnsupportedAddressTypeException If the type of the given address is not supported
   * @throws ClosedChannelException If this channel is closed
   * @throws IOException If some other I/O error occurs
   */
  public ServerSocketChannel bind(SocketAddress local, int backlog);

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
  public ServerSocketChannel setOption(SocketOption<T> name, T value);

  /**
   * Retrieves a server socket associated with this channel.
   * @return A server socket associated with this channel
   * @throws UnsupportedOperationException If the channel's socket is not an Internet protocol socket
   */
  public ServerSocket socket();

  /**
   * Accepts a connection made to this channel's socket.
   * @return The socket channel for the new connection, or `null` if this channel is in non-blocking mode and no connection is available to be accepted
   * @throws ClosedChannelException If this channel is closed
   * @throws AsynchronousCloseException If another thread closes this channel while the accept operation is in progress
   * @throws ClosedByInterruptException If another thread interrupts the current thread while the accept operation is in progress, thereby closing the channel and setting the current thread's interrupted status
   * @throws NotYetBoundException If this channel's socket has not yet been bound
   * @throws IOException If some other I/O error occurs
   */
  public SocketChannel accept();

  /**
   * Returns the socket address that this channel's socket is bound to.
   * @return The socket address that the socket is bound to, or `null` if the channel's socket is not bound
   * @throws ClosedChannelException If the channel is closed
   * @throws IOException If an I/O error occurs
   */
  public SocketAddress getLocalAddress();
}
