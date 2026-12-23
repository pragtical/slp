import java.nio.channels.AcceptPendingException;

/**
 * Unchecked exception thrown when an attempt is made to initiate an accept operation on a channel and a previous accept operation has not completed.
 */
public class AcceptPendingException extends IllegalStateException {

  /**
   * Constructs an instance of this class.
   */
  public AcceptPendingException();
}
