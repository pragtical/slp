import java.nio.channels.WritePendingException;

/**
 * Unchecked exception thrown when an attempt is made to write to an asynchronous socket channel and a previous write has not completed.
 */
public class WritePendingException extends IllegalStateException {

  /**
   * Constructs an instance of this class.
   */
  public WritePendingException();
}
