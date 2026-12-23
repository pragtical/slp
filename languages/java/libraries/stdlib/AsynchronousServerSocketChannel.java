import java.nio.channels.AsynchronousServerSocketChannel;

/**
 * An asynchronous channel for stream-oriented listening sockets.
 */
public class AsynchronousServerSocketChannel extends AsynchronousChannel, NetworkChannel {

  /**
   * Returns the provider that created this channel.
   * @return The provider that created this channel
   */
  public AsynchronousChannelProvider provider();

  /**
   * Opens an asynchronous server-socket channel.
   * @param group The group to which the newly constructed channel should be bound, or `null` for the default group
   * @return A new asynchronous server socket channel
   * @throws ShutdownChannelGroupException If the channel group is shutdown
   * @throws IOException If an I/O error occurs
   */
  public static AsynchronousServerSocketChannel open(AsynchronousChannelGroup group);

  /**
   * Opens an asynchronous server-socket channel.
   * @return A new asynchronous server socket channel
   * @throws IOException If an I/O error occurs
   */
  public static AsynchronousServerSocketChannel open();

  /**
   * Binds the channel's socket to a local address and configures the socket to listen for connections.
   * @param local The local address to bind the socket, or `null` to bind to an automatically assigned socket address
   * @return This channel
   */
  public AsynchronousServerSocketChannel bind(SocketAddress local);

  /**
   * Binds the channel's socket to a local address and configures the socket to listen for connections.
   * @param local The local address to bind the socket, or `null` to bind to an automatically assigned socket address
   * @param backlog The maximum number of pending connections
   * @return This channel
   * @throws AlreadyBoundException If the socket is already bound
   * @throws UnsupportedAddressTypeException If the type of the given address is not supported
   * @throws ClosedChannelException If the channel is closed
   * @throws IOException If some other I/O error occurs
   */
  public AsynchronousServerSocketChannel bind(SocketAddress local, int backlog);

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
  public AsynchronousServerSocketChannel setOption(SocketOption<T> name, T value);

  /**
   * Accepts a connection.
   * @param attachment The object to attach to the I/O operation; can be `null`
   * @param handler The handler for consuming the result
   * @throws AcceptPendingException If an accept operation is already in progress on this channel
   * @throws NotYetBoundException If this channel's socket has not yet been bound
   * @throws ShutdownChannelGroupException If the channel group has terminated
   */
  public void accept(A attachment, CompletionHandler<AsynchronousSocketChannel, ? super A> handler);

  /**
   * Accepts a connection.
   * @return a `Future` object representing the pending result
   * @throws AcceptPendingException If an accept operation is already in progress on this channel
   * @throws NotYetBoundException If this channel's socket has not yet been bound
   */
  public Future<AsynchronousSocketChannel> accept();

  /**
   * Returns the socket address that this channel's socket is bound to.
   * @return The socket address that the socket is bound to, or `null` if the channel's socket is not bound
   * @throws ClosedChannelException If the channel is closed
   * @throws IOException If an I/O error occurs
   */
  public SocketAddress getLocalAddress();
}
