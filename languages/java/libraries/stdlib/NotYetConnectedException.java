import java.nio.channels.NotYetConnectedException;

/**
 * Unchecked exception thrown when an attempt is made to invoke an I/O operation upon a socket channel that is not yet connected.
 */
public class NotYetConnectedException extends IllegalStateException {

  /**
   * Constructs an instance of this class.
   */
  public NotYetConnectedException();
}
