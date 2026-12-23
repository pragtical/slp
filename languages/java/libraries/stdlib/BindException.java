import java.net.BindException;

/**
 * Signals that an error occurred while attempting to bind a socket to a local address and port.
 */
public class BindException extends SocketException {

  /**
   * Constructs a new BindException with the specified detail message as to why the bind error occurred.
   * @param msg the detail message
   */
  public BindException(String msg);

  /**
   * Construct a new BindException with no detailed message.
   */
  public BindException();
}
