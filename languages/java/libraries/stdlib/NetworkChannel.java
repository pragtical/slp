import java.nio.channels.NetworkChannel;

/**
 * A channel to a network socket.
 */
public interface NetworkChannel extends Channel {

  /**
   * Binds the channel's socket to a local address.
   * @param local The address to bind the socket, or `null` to bind the socket to an automatically assigned socket address
   * @return This channel
   * @throws AlreadyBoundException If the socket is already bound
   * @throws UnsupportedAddressTypeException If the type of the given address is not supported
   * @throws ClosedChannelException If the channel is closed
   * @throws IOException If some other I/O error occurs
   */
  public NetworkChannel bind(SocketAddress local);

  /**
   * Returns the socket address that this channel's socket is bound to.
   * @return The socket address that the socket is bound to, or `null` if the channel's socket is not bound
   * @throws ClosedChannelException If the channel is closed
   * @throws IOException If an I/O error occurs
   */
  public SocketAddress getLocalAddress();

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
  public NetworkChannel setOption(SocketOption<T> name, T value);

  /**
   * Returns the value of a socket option.
   * @param name The socket option
   * @return The value of the socket option. A value of `null` may be a valid value for some socket options.
   * @throws UnsupportedOperationException If the socket option is not supported by this channel
   * @throws ClosedChannelException If this channel is closed
   * @throws IOException If an I/O error occurs
   */
  public T getOption(SocketOption<T> name);

  /**
   * Returns a set of the socket options supported by this channel.
   * @return A set of the socket options supported by this channel
   */
  public Set<SocketOption<?>> supportedOptions();
}
