import java.nio.channels.AlreadyBoundException;

/**
 * Unchecked exception thrown when an attempt is made to bind the socket a network oriented channel that is already bound.
 */
public class AlreadyBoundException extends IllegalStateException {

  /**
   * Constructs an instance of this class.
   */
  public AlreadyBoundException();
}
