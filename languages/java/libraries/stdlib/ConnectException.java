import java.net.ConnectException;

/**
 * Signals that an error occurred while attempting to connect a socket to a remote address and port.
 */
public class ConnectException extends SocketException {

  /**
   * Constructs a new ConnectException with the specified detail message as to why the connect error occurred.
   * @param msg the detail message
   */
  public ConnectException(String msg);

  /**
   * Construct a new ConnectException with no detailed message.
   */
  public ConnectException();
}
