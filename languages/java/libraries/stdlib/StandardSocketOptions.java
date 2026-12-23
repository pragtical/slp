import java.net.StandardSocketOptions;

/**
 * Defines the standard socket options.
 */
public class StandardSocketOptions {

  /**
   * Allow transmission of broadcast datagrams.
   */
  public static final SocketOption<Boolean> SO_BROADCAST;

  /**
   * Keep connection alive.
   */
  public static final SocketOption<Boolean> SO_KEEPALIVE;

  /**
   * The size of the socket send buffer.
   */
  public static final SocketOption<Integer> SO_SNDBUF;

  /**
   * The size of the socket receive buffer.
   */
  public static final SocketOption<Integer> SO_RCVBUF;

  /**
   * Re-use address.
   */
  public static final SocketOption<Boolean> SO_REUSEADDR;

  /**
   * Re-use port.
   */
  public static final SocketOption<Boolean> SO_REUSEPORT;

  /**
   * Linger on close if data is present.
   */
  public static final SocketOption<Integer> SO_LINGER;

  /**
   * The Type of Service (ToS) octet in the Internet Protocol (IP) header.
   */
  public static final SocketOption<Integer> IP_TOS;

  /**
   * The network interface for Internet Protocol (IP) multicast datagrams.
   */
  public static final SocketOption<NetworkInterface> IP_MULTICAST_IF;

  /**
   * The time-to-live for Internet Protocol (IP) multicast datagrams.
   */
  public static final SocketOption<Integer> IP_MULTICAST_TTL;

  /**
   * Loopback for Internet Protocol (IP) multicast datagrams.
   */
  public static final SocketOption<Boolean> IP_MULTICAST_LOOP;

  /**
   * Disable the Nagle algorithm.
   */
  public static final SocketOption<Boolean> TCP_NODELAY;
}
