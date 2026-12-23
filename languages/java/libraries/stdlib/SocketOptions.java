import java.net.SocketOptions;

/**
 * Interface of methods to get/set socket options.
 */
public interface SocketOptions {

  /**
   * Enable/disable the option specified by `optID`.
   * @param optID identifies the option
   * @param value the parameter of the socket option
   * @throws SocketException if the option is unrecognized, the socket is closed, or some low-level error occurred
   */
  public void setOption(int optID, Object value);

  /**
   * Fetch the value of an option.
   * @param optID an `int` identifying the option to fetch
   * @return the value of the option
   * @throws SocketException if the socket is closed or if `optID` is unknown along the protocol stack
   */
  public Object getOption(int optID);

  /**
   * See `StandardSocketOptions#TCP_NODELAY` for description of this socket option.
   */
  public static final int TCP_NODELAY;

  /**
   * Fetch the local address binding of a socket.
   */
  public static final int SO_BINDADDR;

  /**
   * See `StandardSocketOptions#SO_REUSEADDR` for description of this socket option.
   */
  public static final int SO_REUSEADDR;

  /**
   * See `StandardSocketOptions#SO_REUSEPORT` for description of this socket option.
   */
  public static final int SO_REUSEPORT;

  /**
   * See `StandardSocketOptions#SO_BROADCAST` for description of this socket option.
   */
  public static final int SO_BROADCAST;

  /**
   * See `StandardSocketOptions#IP_MULTICAST_IF` for description of this socket option.
   */
  public static final int IP_MULTICAST_IF;

  /**
   * This option is used to both set and fetch the outgoing interface on which the multicast packets are sent.
   */
  public static final int IP_MULTICAST_IF2;

  /**
   * See `StandardSocketOptions#IP_MULTICAST_LOOP` for description of this socket option.
   */
  public static final int IP_MULTICAST_LOOP;

  /**
   * See `StandardSocketOptions#IP_TOS` for description of this socket option.
   */
  public static final int IP_TOS;

  /**
   * See `StandardSocketOptions#SO_LINGER` for description of this socket option.
   */
  public static final int SO_LINGER;

  /**
   * This option is used to both set and fetch a timeout value on blocking `Socket` operations: `ServerSocket.accept()` `Socket InputStream.read()` `DatagramSocket.receive()`
   */
  public static final int SO_TIMEOUT;

  /**
   * See `StandardSocketOptions#SO_SNDBUF` for description of this socket option.
   */
  public static final int SO_SNDBUF;

  /**
   * See `StandardSocketOptions#SO_RCVBUF` for description of this socket option.
   */
  public static final int SO_RCVBUF;

  /**
   * See `StandardSocketOptions#SO_KEEPALIVE` for description of this socket option.
   */
  public static final int SO_KEEPALIVE;

  /**
   * When this option is set, any TCP urgent data received on the socket will be received through the socket input stream.
   */
  public static final int SO_OOBINLINE;
}
