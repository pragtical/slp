import javax.net.ServerSocketFactory;

/**
 * This class creates server sockets.
 */
public class ServerSocketFactory {

  /**
   * Returns a copy of the environment's default socket factory.
   * @return the `ServerSocketFactory`
   */
  public static ServerSocketFactory getDefault();

  /**
   * Returns an unbound server socket.
   * @return the unbound socket
   * @throws IOException if the socket cannot be created
   */
  public ServerSocket createServerSocket();

  /**
   * Returns a server socket bound to the specified port.
   * @param port the port to listen to
   * @return the `ServerSocket`
   * @throws IOException for networking errors
   * @throws IllegalArgumentException if the port parameter is outside the specified range of valid port values, which is between 0 and 65535, inclusive.
   */
  public ServerSocket createServerSocket(int port);

  /**
   * Returns a server socket bound to the specified port, and uses the specified connection backlog.
   * @param port the port to listen to
   * @param backlog how many connections are queued
   * @return the `ServerSocket`
   * @throws IOException for networking errors
   * @throws IllegalArgumentException if the port parameter is outside the specified range of valid port values, which is between 0 and 65535, inclusive.
   */
  public ServerSocket createServerSocket(int port, int backlog);

  /**
   * Returns a server socket bound to the specified port, with a specified listen backlog and local IP.
   * @param port the port to listen to
   * @param backlog how many connections are queued
   * @param ifAddress the network interface address to use
   * @return the `ServerSocket`
   * @throws IOException for networking errors
   * @throws IllegalArgumentException if the port parameter is outside the specified range of valid port values, which is between 0 and 65535, inclusive.
   */
  public ServerSocket createServerSocket(int port, int backlog, InetAddress ifAddress);
}
