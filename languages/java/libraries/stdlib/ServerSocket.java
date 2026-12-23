import java.net.ServerSocket;

/**
 * This class implements server sockets.
 */
public class ServerSocket extends Closeable {

  /**
   * Creates an unbound server socket.
   * @throws IOException IO error when opening the socket.
   */
  public ServerSocket();

  /**
   * Creates a server socket, bound to the specified port.
   * @param port the port number, or `0` to use a port number that is automatically allocated.
   * @throws IOException if an I/O error occurs when opening the socket.
   * @throws IllegalArgumentException if the port parameter is outside the specified range of valid port values, which is between 0 and 65535, inclusive.
   */
  public ServerSocket(int port);

  /**
   * Creates a server socket and binds it to the specified local port number, with the specified backlog.
   * @param port the port number, or `0` to use a port number that is automatically allocated.
   * @param backlog requested maximum length of the queue of incoming connections.
   * @throws IOException if an I/O error occurs when opening the socket.
   * @throws IllegalArgumentException if the port parameter is outside the specified range of valid port values, which is between 0 and 65535, inclusive.
   */
  public ServerSocket(int port, int backlog);

  /**
   * Create a server with the specified port, listen backlog, and local IP address to bind to.
   * @param port the port number, or `0` to use a port number that is automatically allocated.
   * @param backlog requested maximum length of the queue of incoming connections.
   * @param bindAddr the local InetAddress the server will bind to
   * @throws IOException if an I/O error occurs when opening the socket.
   * @throws IllegalArgumentException if the port parameter is outside the specified range of valid port values, which is between 0 and 65535, inclusive.
   */
  public ServerSocket(int port, int backlog, InetAddress bindAddr);

  /**
   * Binds the `ServerSocket` to a specific address (IP address and port number).
   * @param endpoint The IP address and port number to bind to.
   * @throws IOException if the bind operation fails, the socket is already bound or the socket is closed.
   * @throws IllegalArgumentException if endpoint is a SocketAddress subclass not supported by this socket
   */
  public void bind(SocketAddress endpoint);

  /**
   * Binds the `ServerSocket` to a specific address (IP address and port number).
   * @param endpoint The IP address and port number to bind to.
   * @param backlog requested maximum length of the queue of incoming connections.
   * @throws IOException if the bind operation fails, the socket is already bound or the socket is closed.
   * @throws IllegalArgumentException if endpoint is a SocketAddress subclass not supported by this socket
   */
  public void bind(SocketAddress endpoint, int backlog);

  /**
   * Returns the local address of this server socket.
   * @return the address to which this socket is bound, or `null` if the socket is unbound.
   */
  public InetAddress getInetAddress();

  /**
   * Returns the port number on which this socket is listening.
   * @return the port number to which this socket is listening or -1 if the socket is not bound yet.
   */
  public int getLocalPort();

  /**
   * Returns the address of the endpoint this socket is bound to.
   * @return a `SocketAddress` representing the local endpoint of this socket, or `null` if the socket is not bound yet.
   */
  public SocketAddress getLocalSocketAddress();

  /**
   * Listens for a connection to be made to this socket and accepts it.
   * @throws IOException if an I/O error occurs when waiting for a connection, the socket is not bound or the socket is closed.
   * @throws SocketTimeoutException if a timeout was previously set with setSoTimeout and the timeout has been reached.
   * @throws java.nio.channels.IllegalBlockingModeException if this socket has an associated channel, the channel is in non-blocking mode, and there is no connection ready to be accepted
   * @return the new Socket
   */
  public Socket accept();

  /**
   * Closes this socket.
   * @throws IOException if an I/O error occurs when closing the socket.
   */
  public void close();

  /**
   * Returns the unique `java.nio.channels.ServerSocketChannel` object associated with this socket, if any.
   * @return the server-socket channel associated with this socket, or `null` if this socket was not created for a channel
   */
  public ServerSocketChannel getChannel();

  /**
   * Returns the binding state of the ServerSocket.
   * @return true if the ServerSocket successfully bound to an address
   */
  public boolean isBound();

  /**
   * Returns the closed state of the ServerSocket.
   * @return true if the socket has been closed
   */
  public boolean isClosed();

  /**
   * Enable/disable `SO_TIMEOUT` with the specified timeout, in milliseconds.
   * @param timeout the specified timeout, in milliseconds
   * @throws SocketException if there is an error in the underlying protocol, such as a TCP error, or the socket is closed.
   * @throws IllegalArgumentException if `timeout` is negative
   */
  public void setSoTimeout(int timeout);

  /**
   * Retrieve setting for `SO_TIMEOUT`.
   * @return the `SO_TIMEOUT` value
   * @throws IOException if an I/O error occurs or the socket is closed.
   */
  public int getSoTimeout();

  /**
   * Enable/disable the `SO_REUSEADDR` socket option.
   * @param on whether to enable or disable the socket option
   * @throws SocketException if an error occurs enabling or disabling the `SO_REUSEADDR` socket option, or the socket is closed.
   */
  public void setReuseAddress(boolean on);

  /**
   * Tests if `SO_REUSEADDR` is enabled.
   * @return a `boolean` indicating whether or not `SO_REUSEADDR` is enabled.
   * @throws SocketException if there is an error in the underlying protocol, such as a TCP error, or the socket is closed.
   */
  public boolean getReuseAddress();

  /**
   * Returns the implementation address and implementation port of this socket as a `String`.
   * @return a string representation of this socket.
   */
  public String toString();

  /**
   * Sets the server socket implementation factory for the application.
   * @param fac the desired factory.
   * @throws IOException if an I/O error occurs when setting the socket factory.
   * @throws SocketException if the factory has already been defined.
   */
  public static void setSocketFactory(SocketImplFactory fac);

  /**
   * Sets a default proposed value for the `SO_RCVBUF` option for sockets accepted from this `ServerSocket`.
   * @throws SocketException if there is an error in the underlying protocol, such as a TCP error, or the socket is closed.
   * @param size the size to which to set the receive buffer size. This value must be greater than 0.
   * @throws IllegalArgumentException if the value is 0 or is negative.
   */
  public void setReceiveBufferSize(int size);

  /**
   * Gets the value of the `SO_RCVBUF` option for this `ServerSocket`, that is the proposed buffer size that will be used for Sockets accepted from this `ServerSocket`.
   * @return the value of the `SO_RCVBUF` option for this `Socket`.
   * @throws SocketException if there is an error in the underlying protocol, such as a TCP error, or the socket is closed.
   */
  public int getReceiveBufferSize();

  /**
   * Sets performance preferences for this ServerSocket.
   * @param connectionTime An `int` expressing the relative importance of a short connection time
   * @param latency An `int` expressing the relative importance of low latency
   * @param bandwidth An `int` expressing the relative importance of high bandwidth
   */
  public void setPerformancePreferences(int connectionTime, int latency, int bandwidth);

  /**
   * Sets the value of a socket option.
   * @param name The socket option
   * @param value The value of the socket option. A value of `null` may be valid for some options.
   * @return this ServerSocket
   * @throws UnsupportedOperationException if the server socket does not support the option.
   * @throws IllegalArgumentException if the value is not valid for the option.
   * @throws IOException if an I/O error occurs, or if the socket is closed.
   * @throws NullPointerException if name is `null`
   */
  public ServerSocket setOption(SocketOption<T> name, T value);

  /**
   * Returns the value of a socket option.
   * @param name The socket option
   * @return The value of the socket option.
   * @throws UnsupportedOperationException if the server socket does not support the option.
   * @throws IOException if an I/O error occurs, or if the socket is closed.
   * @throws NullPointerException if name is `null`
   */
  public T getOption(SocketOption<T> name);

  /**
   * Returns a set of the socket options supported by this server socket.
   * @return A set of the socket options supported by this socket. This set may be empty if the socket's SocketImpl cannot be created.
   */
  public Set<SocketOption<?>> supportedOptions();
}
