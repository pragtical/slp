import java.nio.channels.AlreadyConnectedException;

/**
 * Unchecked exception thrown when an attempt is made to connect a `SocketChannel` that is already connected.
 */
public class AlreadyConnectedException extends IllegalStateException {

  /**
   * Constructs an instance of this class.
   */
  public AlreadyConnectedException();
}
