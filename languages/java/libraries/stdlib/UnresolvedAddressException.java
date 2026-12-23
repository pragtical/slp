import java.nio.channels.UnresolvedAddressException;

/**
 * Unchecked exception thrown when an attempt is made to invoke a network operation upon an unresolved socket address.
 */
public class UnresolvedAddressException extends IllegalArgumentException {

  /**
   * Constructs an instance of this class.
   */
  public UnresolvedAddressException();
}
