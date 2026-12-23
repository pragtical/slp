import java.nio.channels.ClosedSelectorException;

/**
 * Unchecked exception thrown when an attempt is made to invoke an I/O operation upon a closed selector.
 */
public class ClosedSelectorException extends IllegalStateException {

  /**
   * Constructs an instance of this class.
   */
  public ClosedSelectorException();
}
