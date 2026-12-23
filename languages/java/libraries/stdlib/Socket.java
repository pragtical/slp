import java.net.Socket;

/**
 * This class implements client sockets (also called just "sockets").
 */
public class Socket extends Closeable {

  /**
   * Creates an unconnected Socket.
   */
  public Socket();

  /**
   * Creates an unconnected socket, specifying the type of proxy, if any, that should be used regardless of any other settings.
   * @param proxy a `Proxy` object specifying what kind of proxying should be used.
   * @throws IllegalArgumentException if the proxy is of an invalid type or `null`.
   */
  public Socket(Proxy proxy);

  /**
   * Creates a stream socket and connects it to the specified port number on the named host.
   * @param host the host name, or `null` for the loopback address.
   * @param port the port number.
   * @throws UnknownHostException if the IP address of the host could not be determined.
   * @throws IOException if an I/O error occurs when creating the socket.
   * @throws IllegalArgumentException if the port parameter is outside the specified range of valid port values, which is between 0 and 65535, inclusive.
   */
  public Socket(String host, int port);

  /**
   * Creates a stream socket and connects it to the specified port number at the specified IP address.
   * @param address the IP address.
   * @param port the port number.
   * @throws IOException if an I/O error occurs when creating the socket.
   * @throws IllegalArgumentException if the port parameter is outside the specified range of valid port values, which is between 0 and 65535, inclusive.
   * @throws NullPointerException if `address` is null.
   */
  public Socket(InetAddress address, int port);

  /**
   * Creates a socket and connects it to the specified remote host on the specified remote port.
   * @param host the name of the remote host, or `null` for the loopback address.
   * @param port the remote port
   * @param localAddr the local address the socket is bound to, or `null` for the `anyLocal` address.
   * @param localPort the local port the socket is bound to, or `zero` for a system selected free port.
   * @throws IOException if an I/O error occurs when creating the socket.
   * @throws IllegalArgumentException if the port parameter or localPort parameter is outside the specified range of valid port values, which is between 0 and 65535, inclusive.
   */
  public Socket(String host, int port, InetAddress localAddr, int localPort);

  /**
   * Creates a socket and connects it to the specified remote address on the specified remote port.
   * @param address the remote address
   * @param port the remote port
   * @param localAddr the local address the socket is bound to, or `null` for the `anyLocal` address.
   * @param localPort the local port the socket is bound to or `zero` for a system selected free port.
   * @throws IOException if an I/O error occurs when creating the socket.
   * @throws IllegalArgumentException if the port parameter or localPort parameter is outside the specified range of valid port values, which is between 0 and 65535, inclusive.
   * @throws NullPointerException if `address` is null.
   */
  public Socket(InetAddress address, int port, InetAddress localAddr, int localPort);

  /**
   * Creates a stream socket and connects it to the specified port number on the named host.
   * @param host the host name, or `null` for the loopback address.
   * @param port the port number.
   * @param stream must be true, false is not allowed.
   * @throws IOException if an I/O error occurs when creating the socket.
   * @throws IllegalArgumentException if the stream parameter is `false` or if the port parameter is outside the specified range of valid port values, which is between 0 and 65535, inclusive.
   */
  public Socket(String host, int port, boolean stream);

  /**
   * Creates a socket and connects it to the specified port number at the specified IP address.
   * @param host the IP address.
   * @param port the port number.
   * @param stream must be true, false is not allowed.
   * @throws IOException if an I/O error occurs when creating the socket.
   * @throws IllegalArgumentException if the stream parameter is `false` or if the port parameter is outside the specified range of valid port values, which is between 0 and 65535, inclusive.
   * @throws NullPointerException if `host` is null.
   */
  public Socket(InetAddress host, int port, boolean stream);

  /**
   * Connects this socket to the server.
   * @param endpoint the `SocketAddress`
   * @throws IOException if an error occurs during the connection, the socket is already connected or the socket is closed
   * @throws UnknownHostException if the connection could not be established because the endpoint is an unresolved `InetSocketAddress`
   * @throws java.nio.channels.IllegalBlockingModeException if this socket has an associated channel, and the channel is in non-blocking mode
   * @throws IllegalArgumentException if endpoint is null or is a SocketAddress subclass not supported by this socket
   */
  public void connect(SocketAddress endpoint);

  /**
   * Connects this socket to the server with a specified timeout value.
   * @param endpoint the `SocketAddress`
   * @param timeout the timeout value to be used in milliseconds.
   * @throws IOException if an error occurs during the connection, the socket is already connected or the socket is closed
   * @throws SocketTimeoutException if timeout expires before connecting
   * @throws UnknownHostException if the connection could not be established because the endpoint is an unresolved `InetSocketAddress`
   * @throws java.nio.channels.IllegalBlockingModeException if this socket has an associated channel, and the channel is in non-blocking mode
   * @throws IllegalArgumentException if endpoint is null or is a SocketAddress subclass not supported by this socket, or if `timeout` is negative
   */
  public void connect(SocketAddress endpoint, int timeout);

  /**
   * Binds the socket to a local address.
   * @param bindpoint the `SocketAddress` to bind to
   * @throws IOException if the bind operation fails, the socket is already bound or the socket is closed.
   * @throws IllegalArgumentException if bindpoint is a SocketAddress subclass not supported by this socket
   */
  public void bind(SocketAddress bindpoint);

  /**
   * Returns the address to which the socket is connected.
   * @return the remote IP address to which this socket is connected, or `null` if the socket is not connected.
   */
  public InetAddress getInetAddress();

  /**
   * Gets the local address to which the socket is bound.
   * @return the local address to which the socket is bound, or the wildcard address if the socket is closed or not bound yet.
   */
  public InetAddress getLocalAddress();

  /**
   * Returns the remote port number to which this socket is connected.
   * @return the remote port number to which this socket is connected, or 0 if the socket is not connected yet.
   */
  public int getPort();

  /**
   * Returns the local port number to which this socket is bound.
   * @return the local port number to which this socket is bound or -1 if the socket is not bound yet.
   */
  public int getLocalPort();

  /**
   * Returns the address of the endpoint this socket is connected to, or `null` if it is unconnected.
   * @return a `SocketAddress` representing the remote endpoint of this socket, or `null` if it is not connected yet.
   */
  public SocketAddress getRemoteSocketAddress();

  /**
   * Returns the address of the endpoint this socket is bound to.
   * @return a `SocketAddress` representing the local endpoint of this socket, or `null` if the socket is not bound yet.
   */
  public SocketAddress getLocalSocketAddress();

  /**
   * Returns the unique `SocketChannel` object associated with this socket, if any.
   * @return the socket channel associated with this socket, or `null` if this socket was not created for a channel
   */
  public SocketChannel getChannel();

  /**
   * Returns an input stream for this socket.
   * @return an input stream for reading bytes from this socket.
   * @throws IOException if an I/O error occurs when creating the input stream, the socket is closed, the socket is not connected, or the socket input has been shutdown using `#shutdownInput()`
   */
  public InputStream getInputStream();

  /**
   * Returns an output stream for this socket.
   * @return an output stream for writing bytes to this socket.
   * @throws IOException if an I/O error occurs when creating the output stream, the socket is not connected or the socket is closed.
   */
  public OutputStream getOutputStream();

  /**
   * Enable/disable `TCP_NODELAY` (disable/enable Nagle's algorithm).
   * @param on `true` to enable `TCP_NODELAY`, `false` to disable.
   * @throws SocketException if there is an error in the underlying protocol, such as a TCP error, or the socket is closed.
   */
  public void setTcpNoDelay(boolean on);

  /**
   * Tests if `TCP_NODELAY` is enabled.
   * @return a `boolean` indicating whether or not `TCP_NODELAY` is enabled.
   * @throws SocketException if there is an error in the underlying protocol, such as a TCP error, or the socket is closed.
   */
  public boolean getTcpNoDelay();

  /**
   * Enable/disable `SO_LINGER` with the specified linger time in seconds.
   * @param on whether or not to linger on.
   * @param linger how long to linger for, if on is true.
   * @throws SocketException if there is an error in the underlying protocol, such as a TCP error, or the socket is closed.
   * @throws IllegalArgumentException if the linger value is negative.
   */
  public void setSoLinger(boolean on, int linger);

  /**
   * Returns setting for `SO_LINGER`.
   * @return the setting for `SO_LINGER`.
   * @throws SocketException if there is an error in the underlying protocol, such as a TCP error, or the socket is closed.
   */
  public int getSoLinger();

  /**
   * Send one byte of urgent data on the socket.
   * @param data The byte of data to send
   * @throws IOException if there is an error sending the data.
   */
  public void sendUrgentData(int data);

  /**
   * Enable/disable `SO_OOBINLINE` (receipt of TCP urgent data) By default, this option is disabled and TCP urgent data received on a socket is silently discarded.
   * @param on `true` to enable `SO_OOBINLINE`, `false` to disable.
   * @throws SocketException if there is an error in the underlying protocol, such as a TCP error, or the socket is closed.
   */
  public void setOOBInline(boolean on);

  /**
   * Tests if `SO_OOBINLINE` is enabled.
   * @return a `boolean` indicating whether or not `SO_OOBINLINE` is enabled.
   * @throws SocketException if there is an error in the underlying protocol, such as a TCP error, or the socket is closed.
   */
  public boolean getOOBInline();

  /**
   * Enable/disable `SO_TIMEOUT` with the specified timeout, in milliseconds.
   * @param timeout the specified timeout, in milliseconds.
   * @throws SocketException if there is an error in the underlying protocol, such as a TCP error, or the socket is closed.
   * @throws IllegalArgumentException if `timeout` is negative
   */
  public void setSoTimeout(int timeout);

  /**
   * Returns setting for `SO_TIMEOUT`.
   * @return the setting for `SO_TIMEOUT`
   * @throws SocketException if there is an error in the underlying protocol, such as a TCP error, or the socket is closed.
   */
  public int getSoTimeout();

  /**
   * Sets the `SO_SNDBUF` option to the specified value for this `Socket`.
   * @param size the size to which to set the send buffer size. This value must be greater than 0.
   * @throws SocketException if there is an error in the underlying protocol, such as a TCP error, or the socket is closed.
   * @throws IllegalArgumentException if the value is 0 or is negative.
   */
  public void setSendBufferSize(int size);

  /**
   * Get value of the `SO_SNDBUF` option for this `Socket`, that is the buffer size used by the platform for output on this `Socket`.
   * @return the value of the `SO_SNDBUF` option for this `Socket`.
   * @throws SocketException if there is an error in the underlying protocol, such as a TCP error, or the socket is closed.
   */
  public int getSendBufferSize();

  /**
   * Sets the `SO_RCVBUF` option to the specified value for this `Socket`.
   * @param size the size to which to set the receive buffer size. This value must be greater than 0.
   * @throws IllegalArgumentException if the value is 0 or is negative.
   * @throws SocketException if there is an error in the underlying protocol, such as a TCP error, or the socket is closed.
   */
  public void setReceiveBufferSize(int size);

  /**
   * Gets the value of the `SO_RCVBUF` option for this `Socket`, that is the buffer size used by the platform for input on this `Socket`.
   * @return the value of the `SO_RCVBUF` option for this `Socket`.
   * @throws SocketException if there is an error in the underlying protocol, such as a TCP error, or the socket is closed.
   */
  public int getReceiveBufferSize();

  /**
   * Enable/disable `SO_KEEPALIVE`.
   * @param on whether or not to have socket keep alive turned on.
   * @throws SocketException if there is an error in the underlying protocol, such as a TCP error, or the socket is closed.
   */
  public void setKeepAlive(boolean on);

  /**
   * Tests if `SO_KEEPALIVE` is enabled.
   * @return a `boolean` indicating whether or not `SO_KEEPALIVE` is enabled.
   * @throws SocketException if there is an error in the underlying protocol, such as a TCP error, or the socket is closed.
   */
  public boolean getKeepAlive();

  /**
   * Sets traffic class or type-of-service octet in the IP header for packets sent from this Socket.
   * @param tc an `int` value for the bitset.
   * @throws SocketException if there is an error setting the traffic class or type-of-service, or the socket is closed.
   */
  public void setTrafficClass(int tc);

  /**
   * Gets traffic class or type-of-service in the IP header for packets sent from this Socket
   * @return the traffic class or type-of-service already set
   * @throws SocketException if there is an error obtaining the traffic class or type-of-service value, or the socket is closed.
   */
  public int getTrafficClass();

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
   * Closes this socket.
   * @throws IOException if an I/O error occurs when closing this socket.
   */
  public void close();

  /**
   * Shutdown the connection for reading without closing the socket.
   * @throws IOException if an I/O error occurs when shutting down this socket, the socket is not connected, the socket is already shutdown for reading, or the socket is closed.
   */
  public void shutdownInput();

  /**
   * Shutdown the connection for writing without closing the socket.
   * @throws IOException if an I/O error occurs when shutting down this socket, the socket is not connected, the socket is already shutdown for writing, or the socket is closed.
   */
  public void shutdownOutput();

  /**
   * Converts this socket to a `String`.
   * @return a string representation of this socket.
   */
  public String toString();

  /**
   * Returns the connection state of the socket.
   * @return true if the socket was successfully connected to a server
   */
  public boolean isConnected();

  /**
   * Returns the binding state of the socket.
   * @return true if the socket was successfully bound to an address
   */
  public boolean isBound();

  /**
   * Returns the closed state of the socket.
   * @return true if the socket has been closed
   */
  public boolean isClosed();

  /**
   * Returns `true` if the socket was shutdown for reading.
   * @return true only if a prior call to `#shutdownInput()` completed successfully, false otherwise
   */
  public boolean isInputShutdown();

  /**
   * Returns `true` if the socket was shutdown for writing.
   * @return true only if a prior call to `#shutdownOutput()` completed successfully, false otherwise
   */
  public boolean isOutputShutdown();

  /**
   * Sets the client socket implementation factory for the application.
   * @param fac the desired factory.
   * @throws IOException if an I/O error occurs when setting the socket factory.
   * @throws SocketException if the factory is already defined.
   */
  public static void setSocketImplFactory(SocketImplFactory fac);

  /**
   * Sets performance preferences for this socket.
   * @param connectionTime An `int` expressing the relative importance of a short connection time
   * @param latency An `int` expressing the relative importance of low latency
   * @param bandwidth An `int` expressing the relative importance of high bandwidth
   */
  public void setPerformancePreferences(int connectionTime, int latency, int bandwidth);

  /**
   * Sets the value of a socket option.
   * @param name The socket option
   * @param value The value of the socket option. A value of `null` may be valid for some options.
   * @return this Socket
   * @throws UnsupportedOperationException if the socket does not support the option.
   * @throws IllegalArgumentException if the value is not valid for the option.
   * @throws IOException if an I/O error occurs, or if the socket is closed.
   * @throws NullPointerException if name is `null`
   */
  public Socket setOption(SocketOption<T> name, T value);

  /**
   * Returns the value of a socket option.
   * @param name The socket option
   * @return The value of the socket option.
   * @throws UnsupportedOperationException if the socket does not support the option.
   * @throws IOException if an I/O error occurs, or if the socket is closed.
   * @throws NullPointerException if name is `null`
   */
  public T getOption(SocketOption<T> name);

  /**
   * Returns a set of the socket options supported by this socket.
   * @return A set of the socket options supported by this socket. This set may be empty if the socket's SocketImpl cannot be created.
   */
  public Set<SocketOption<?>> supportedOptions();
}
