import java.net.DatagramSocket;

/**
 * This class represents a socket for sending and receiving datagram packets.
 */
public class DatagramSocket extends Closeable {

  /**
   * Constructs a datagram socket and binds it to any available port on the local host machine.
   * @throws SocketException if the socket could not be opened, or the socket could not be bound.
   */
  public DatagramSocket();

  /**
   * Creates a datagram socket, bound to the specified local socket address.
   * @param bindaddr local socket address to bind, or `null` for an unbound socket.
   * @throws SocketException if the socket could not be opened, or the socket could not bind to the specified local port.
   * @throws IllegalArgumentException if bindaddr is a SocketAddress subclass not supported by this socket.
   */
  public DatagramSocket(SocketAddress bindaddr);

  /**
   * Constructs a datagram socket and binds it to the specified port on the local host machine.
   * @param port local port to use in the bind operation.
   * @throws SocketException if the socket could not be opened, or the socket could not bind to the specified local port.
   * @throws IllegalArgumentException if port is out of range.
   */
  public DatagramSocket(int port);

  /**
   * Creates a datagram socket, bound to the specified local address.
   * @param port local port to use in the bind operation.
   * @param laddr local address to bind (can be `null`)
   * @throws SocketException if the socket could not be opened, or the socket could not bind to the specified local port.
   * @throws IllegalArgumentException if port is out of range.
   */
  public DatagramSocket(int port, InetAddress laddr);

  /**
   * Binds this DatagramSocket to a specific address and port.
   * @param addr The address and port to bind to.
   * @throws SocketException if any error happens during the bind, or if the socket is already bound or is closed.
   * @throws IllegalArgumentException if addr is a SocketAddress subclass not supported by this socket.
   */
  public void bind(SocketAddress addr);

  /**
   * Connects the socket to a remote address for this socket.
   * @param address the remote address for the socket
   * @param port the remote port for the socket.
   * @throws IllegalArgumentException if the address is null, or the port is out of range.
   * @throws UncheckedIOException if the port is 0 or connect fails, for example, if the destination address is non-routable
   */
  public void connect(InetAddress address, int port);

  /**
   * Connects this socket to a remote socket address (IP address + port number).
   * @param addr The remote address.
   * @throws SocketException if the connect fails
   * @throws IllegalArgumentException if `addr` is `null`, or `addr` is a SocketAddress subclass not supported by this socket
   */
  public void connect(SocketAddress addr);

  /**
   * Disconnects the socket.
   * @throws UncheckedIOException may be thrown if disconnect fails to dissolve the association and restore the socket to a consistent state.
   */
  public void disconnect();

  /**
   * Returns the binding state of the socket.
   * @return true if the socket successfully bound to an address
   */
  public boolean isBound();

  /**
   * Returns the connection state of the socket.
   * @return true if the socket successfully connected to a server
   */
  public boolean isConnected();

  /**
   * Returns the address to which this socket is connected.
   * @return the address to which this socket is connected.
   */
  public InetAddress getInetAddress();

  /**
   * Returns the port number to which this socket is connected.
   * @return the port number to which this socket is connected.
   */
  public int getPort();

  /**
   * Returns the address of the endpoint this socket is connected to, or `null` if it is unconnected.
   * @return a `SocketAddress` representing the remote endpoint of this socket, or `null` if it is not connected yet.
   */
  public SocketAddress getRemoteSocketAddress();

  /**
   * Returns the address of the endpoint this socket is bound to.
   * @return a `SocketAddress` representing the local endpoint of this socket, or `null` if it is closed or not bound yet.
   */
  public SocketAddress getLocalSocketAddress();

  /**
   * Sends a datagram packet from this socket.
   * @param p the `DatagramPacket` to be sent.
   * @throws IOException if an I/O error occurs, or the socket is closed.
   * @throws PortUnreachableException may be thrown if the socket is connected to a currently unreachable destination. Note, there is no guarantee that the exception will be thrown.
   * @throws java.nio.channels.IllegalBlockingModeException if this socket has an associated channel, and the channel is in non-blocking mode.
   * @throws IllegalArgumentException if the socket is connected, and connected address and packet address differ, or if the socket is not connected and the packet address is not set or if its port is out of range.
   */
  public void send(DatagramPacket p);

  /**
   * Receives a datagram packet from this socket.
   * @param p the `DatagramPacket` into which to place the incoming data.
   * @throws IOException if an I/O error occurs, or the socket is closed.
   * @throws SocketTimeoutException if setSoTimeout was previously called and the timeout has expired.
   * @throws PortUnreachableException may be thrown if the socket is connected to a currently unreachable destination. Note, there is no guarantee that the exception will be thrown.
   * @throws java.nio.channels.IllegalBlockingModeException if this socket has an associated channel, and the channel is in non-blocking mode.
   */
  public void receive(DatagramPacket p);

  /**
   * Gets the local address to which the socket is bound.
   * @return the local address to which the socket is bound, `null` if the socket is closed, or an `InetAddress` representing `wildcard` address if the socket is not bound
   */
  public InetAddress getLocalAddress();

  /**
   * Returns the port number on the local host to which this socket is bound.
   * @return the port number on the local host to which this socket is bound, `-1` if the socket is closed, or `0` if it is not bound yet.
   */
  public int getLocalPort();

  /**
   * Enable/disable SO_TIMEOUT with the specified timeout, in milliseconds.
   * @param timeout the specified timeout in milliseconds.
   * @throws SocketException if there is an error in the underlying protocol, such as an UDP error, or the socket is closed.
   * @throws IllegalArgumentException if `timeout` is negative
   */
  public void setSoTimeout(int timeout);

  /**
   * Retrieve setting for SO_TIMEOUT.
   * @return the setting for SO_TIMEOUT
   * @throws SocketException if there is an error in the underlying protocol, such as an UDP error, or the socket is closed.
   */
  public int getSoTimeout();

  /**
   * Sets the SO_SNDBUF option to the specified value for this `DatagramSocket`.
   * @param size the size to which to set the send buffer size, in bytes. This value must be greater than 0.
   * @throws SocketException if there is an error in the underlying protocol, such as an UDP error, or the socket is closed.
   * @throws IllegalArgumentException if the value is 0 or is negative.
   */
  public void setSendBufferSize(int size);

  /**
   * Get value of the SO_SNDBUF option for this `DatagramSocket`, that is the buffer size, in bytes, used by the platform for output on this `DatagramSocket`.
   * @return the value of the SO_SNDBUF option for this `DatagramSocket`
   * @throws SocketException if there is an error in the underlying protocol, such as an UDP error, or the socket is closed.
   */
  public int getSendBufferSize();

  /**
   * Sets the SO_RCVBUF option to the specified value for this `DatagramSocket`.
   * @param size the size to which to set the receive buffer size, in bytes. This value must be greater than 0.
   * @throws SocketException if there is an error in the underlying protocol, such as an UDP error, or the socket is closed.
   * @throws IllegalArgumentException if the value is 0 or is negative.
   */
  public void setReceiveBufferSize(int size);

  /**
   * Get value of the SO_RCVBUF option for this `DatagramSocket`, that is the buffer size, in bytes, used by the platform for input on this `DatagramSocket`.
   * @return the value of the SO_RCVBUF option for this `DatagramSocket`
   * @throws SocketException if there is an error in the underlying protocol, such as an UDP error, or the socket is closed.
   */
  public int getReceiveBufferSize();

  /**
   * Enable/disable the SO_REUSEADDR socket option.
   * @param on whether to enable or disable the
   * @throws SocketException if an error occurs enabling or disabling the `SO_REUSEADDR` socket option, or the socket is closed.
   */
  public void setReuseAddress(boolean on);

  /**
   * Tests if SO_REUSEADDR is enabled.
   * @return a `boolean` indicating whether or not SO_REUSEADDR is enabled.
   * @throws SocketException if there is an error in the underlying protocol, such as an UDP error, or the socket is closed.
   */
  public boolean getReuseAddress();

  /**
   * Enable/disable SO_BROADCAST.
   * @param on whether or not to have broadcast turned on.
   * @throws SocketException if there is an error in the underlying protocol, such as an UDP error, or the socket is closed.
   */
  public void setBroadcast(boolean on);

  /**
   * Tests if SO_BROADCAST is enabled.
   * @return a `boolean` indicating whether or not SO_BROADCAST is enabled.
   * @throws SocketException if there is an error in the underlying protocol, such as an UDP error, or the socket is closed.
   */
  public boolean getBroadcast();

  /**
   * Sets traffic class or type-of-service octet in the IP datagram header for datagrams sent from this DatagramSocket.
   * @param tc an `int` value for the bitset.
   * @throws SocketException if there is an error setting the traffic class or type-of-service, or the socket is closed.
   */
  public void setTrafficClass(int tc);

  /**
   * Gets traffic class or type-of-service in the IP datagram header for packets sent from this DatagramSocket.
   * @return the traffic class or type-of-service already set
   * @throws SocketException if there is an error obtaining the traffic class or type-of-service value, or the socket is closed.
   */
  public int getTrafficClass();

  /**
   * Closes this datagram socket.
   */
  public void close();

  /**
   * Returns whether the socket is closed or not.
   * @return true if the socket has been closed
   */
  public boolean isClosed();

  /**
   * Returns the unique `java.nio.channels.DatagramChannel` object associated with this datagram socket, if any.
   * @return the datagram channel associated with this datagram socket, or `null` if this socket was not created for a channel
   */
  public DatagramChannel getChannel();

  /**
   * Sets the datagram socket implementation factory for the application.
   * @param fac the desired factory.
   * @throws IOException if an I/O error occurs when setting the datagram socket factory.
   * @throws SocketException if the factory is already defined.
   */
  public static void setDatagramSocketImplFactory(DatagramSocketImplFactory fac);

  /**
   * Sets the value of a socket option.
   * @param name The socket option
   * @param value The value of the socket option. A value of `null` may be valid for some options.
   * @return this DatagramSocket
   * @throws UnsupportedOperationException if the datagram socket does not support the option.
   * @throws IllegalArgumentException if the value is not valid for the option.
   * @throws IOException if an I/O error occurs, or if the socket is closed.
   * @throws NullPointerException if name is `null`
   */
  public DatagramSocket setOption(SocketOption<T> name, T value);

  /**
   * Returns the value of a socket option.
   * @param name The socket option
   * @return The value of the socket option.
   * @throws UnsupportedOperationException if the datagram socket does not support the option.
   * @throws IOException if an I/O error occurs, or if the socket is closed.
   * @throws NullPointerException if name is `null`
   */
  public T getOption(SocketOption<T> name);

  /**
   * Returns a set of the socket options supported by this socket.
   * @return A set of the socket options supported by this socket. This set may be empty if the socket's DatagramSocketImpl cannot be created.
   */
  public Set<SocketOption<?>> supportedOptions();

  /**
   * Joins a multicast group.
   * @param mcastaddr indicates the multicast address to join.
   * @param netIf specifies the local interface to receive multicast datagram packets, or `null`.
   * @throws IOException if there is an error joining, or when the address is not a multicast address, or the platform does not support multicasting, or the socket is closed
   * @throws IllegalArgumentException if mcastaddr is `null` or is a SocketAddress subclass not supported by this socket
   */
  public void joinGroup(SocketAddress mcastaddr, NetworkInterface netIf);

  /**
   * Leave a multicast group on a specified local interface.
   * @param mcastaddr is the multicast address to leave. This should contain the same IP address than that used for `joining` the group.
   * @throws IOException if there is an error leaving or when the address is not a multicast address, or the socket is closed.
   * @throws IllegalArgumentException if mcastaddr is `null` or is a SocketAddress subclass not supported by this socket.
   */
  public void leaveGroup(SocketAddress mcastaddr, NetworkInterface netIf);
}
