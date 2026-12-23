import javax.net.SocketFactory;

/**
 * This class creates sockets.
 */
public class SocketFactory {

  /**
   * Returns a copy of the environment's default socket factory.
   * @return the default `SocketFactory`
   */
  public static SocketFactory getDefault();

  /**
   * Creates an unconnected socket.
   * @return the unconnected socket
   * @throws IOException if the socket cannot be created
   */
  public Socket createSocket();

  /**
   * Creates a socket and connects it to the specified remote host at the specified remote port.
   * @param host the server host name with which to connect, or `null` for the loopback address.
   * @param port the server port
   * @return the `Socket`
   * @throws IOException if an I/O error occurs when creating the socket
   * @throws UnknownHostException if the host is not known
   * @throws IllegalArgumentException if the port parameter is outside the specified range of valid port values, which is between 0 and 65535, inclusive.
   */
  public Socket createSocket(String host, int port);

  /**
   * Creates a socket and connects it to the specified remote host on the specified remote port.
   * @param host the server host name with which to connect, or `null` for the loopback address.
   * @param port the server port
   * @param localHost the local address the socket is bound to
   * @param localPort the local port the socket is bound to
   * @return the `Socket`
   * @throws IOException if an I/O error occurs when creating the socket
   * @throws UnknownHostException if the host is not known
   * @throws IllegalArgumentException if the port parameter or localPort parameter is outside the specified range of valid port values, which is between 0 and 65535, inclusive.
   */
  public Socket createSocket(String host, int port, InetAddress localHost, int localPort);

  /**
   * Creates a socket and connects it to the specified port number at the specified address.
   * @param host the server host
   * @param port the server port
   * @return the `Socket`
   * @throws IOException if an I/O error occurs when creating the socket
   * @throws IllegalArgumentException if the port parameter is outside the specified range of valid port values, which is between 0 and 65535, inclusive.
   * @throws NullPointerException if `host` is null.
   */
  public Socket createSocket(InetAddress host, int port);

  /**
   * Creates a socket and connect it to the specified remote address on the specified remote port.
   * @param address the server network address
   * @param port the server port
   * @param localAddress the client network address
   * @param localPort the client port
   * @return the `Socket`
   * @throws IOException if an I/O error occurs when creating the socket
   * @throws IllegalArgumentException if the port parameter or localPort parameter is outside the specified range of valid port values, which is between 0 and 65535, inclusive.
   * @throws NullPointerException if `address` is null.
   */
  public Socket createSocket(InetAddress address, int port, InetAddress localAddress, int localPort);
}
