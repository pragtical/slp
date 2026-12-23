import java.nio.channels.NotYetBoundException;

/**
 * Unchecked exception thrown when an attempt is made to invoke an I/O operation upon a server socket channel that is not yet bound.
 */
public class NotYetBoundException extends IllegalStateException {

  /**
   * Constructs an instance of this class.
   */
  public NotYetBoundException();
}
