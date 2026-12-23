import java.nio.channels.ConnectionPendingException;

/**
 * Unchecked exception thrown when an attempt is made to connect a `SocketChannel` for which a non-blocking connection operation is already in progress.
 */
public class ConnectionPendingException extends IllegalStateException {

  /**
   * Constructs an instance of this class.
   */
  public ConnectionPendingException();
}
