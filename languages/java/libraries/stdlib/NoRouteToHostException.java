import java.net.NoRouteToHostException;

/**
 * Signals that an error occurred while attempting to connect a socket to a remote address and port.
 */
public class NoRouteToHostException extends SocketException {

  /**
   * Constructs a new NoRouteToHostException with the specified detail message as to why the remote host cannot be reached.
   * @param msg the detail message
   */
  public NoRouteToHostException(String msg);

  /**
   * Construct a new NoRouteToHostException with no detailed message.
   */
  public NoRouteToHostException();
}
