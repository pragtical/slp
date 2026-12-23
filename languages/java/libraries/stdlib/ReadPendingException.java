import java.nio.channels.ReadPendingException;

/**
 * Unchecked exception thrown when an attempt is made to read from an asynchronous socket channel and a previous read has not completed.
 */
public class ReadPendingException extends IllegalStateException {

  /**
   * Constructs an instance of this class.
   */
  public ReadPendingException();
}
