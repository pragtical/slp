import java.net.MulticastSocket;

/**
 * A `MulticastSocket` is a datagram socket that is convenient for sending and receiving IP multicast datagrams.
 */
public class MulticastSocket extends DatagramSocket {

  /**
   * Constructs a multicast socket and binds it to any available port on the local host machine.
   * @throws IOException if an I/O exception occurs while creating the MulticastSocket
   */
  public MulticastSocket();

  /**
   * Constructs a multicast socket and binds it to the specified port on the local host machine.
   * @param port port to use
   * @throws IOException if an I/O exception occurs while creating the MulticastSocket
   * @throws IllegalArgumentException if port is out of range.
   */
  public MulticastSocket(int port);

  /**
   * Creates a multicast socket, bound to the specified local socket address.
   * @param bindaddr Socket address to bind to, or `null` for an unbound socket.
   * @throws IOException if an I/O exception occurs while creating the MulticastSocket
   */
  public MulticastSocket(SocketAddress bindaddr);

  /**
   * Set the default time-to-live for multicast packets sent out on this `MulticastSocket` in order to control the scope of the multicasts.
   * @param ttl the time-to-live
   * @throws IOException if an I/O exception occurs while setting the default time-to-live value, or the socket is closed.
   */
  public void setTimeToLive(int ttl);

  /**
   * Get the default time-to-live for multicast packets sent out on the socket.
   * @throws IOException if an I/O exception occurs while getting the default time-to-live value, or the socket is closed.
   * @return the default time-to-live value
   */
  public int getTimeToLive();

  /**
   * Joins a multicast group.
   * @param mcastaddr is the multicast address to join
   * @throws IOException if there is an error joining, or when the address is not a multicast address, or the platform does not support multicasting, or the socket is closed.
   */
  public void joinGroup(InetAddress mcastaddr);

  /**
   * Leave a multicast group.
   * @param mcastaddr is the multicast address to leave
   * @throws IOException if there is an error leaving or when the address is not a multicast address, or the socket is closed.
   */
  public void leaveGroup(InetAddress mcastaddr);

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

  /**
   * Set the multicast network interface used by methods whose behavior would be affected by the value of the network interface.
   * @param inf the InetAddress
   * @throws SocketException if there is an error in the underlying protocol, such as a TCP error, or the socket is closed.
   */
  public void setInterface(InetAddress inf);

  /**
   * Retrieve the address of the network interface used for multicast packets.
   * @return An `InetAddress` representing the address of the network interface used for multicast packets, or if no interface has been set, an `InetAddress` representing any local address.
   * @throws SocketException if there is an error in the underlying protocol, such as a TCP error, or the socket is closed.
   */
  public InetAddress getInterface();

  /**
   * Specify the network interface for outgoing multicast datagrams sent on this socket.
   * @param netIf the interface
   * @throws SocketException if there is an error in the underlying protocol, such as a TCP error, or the socket is closed.
   */
  public void setNetworkInterface(NetworkInterface netIf);

  /**
   * Get the multicast network interface set for outgoing multicast datagrams sent from this socket.
   * @throws SocketException if there is an error in the underlying protocol, such as a TCP error, or the socket is closed.
   * @return The multicast `NetworkInterface` currently set. A placeholder NetworkInterface is returned when there is no interface set; it has a single InetAddress to represent any local address.
   */
  public NetworkInterface getNetworkInterface();

  /**
   * Disable/Enable local loopback of multicast datagrams.
   * @param disable `true` to disable the LoopbackMode
   * @throws SocketException if an error occurs while setting the value, or the socket is closed.
   */
  public void setLoopbackMode(boolean disable);

  /**
   * Get the setting for local loopback of multicast datagrams.
   * @throws SocketException if an error occurs while getting the value, or the socket is closed.
   * @return true if the LoopbackMode has been disabled
   */
  public boolean getLoopbackMode();
}
