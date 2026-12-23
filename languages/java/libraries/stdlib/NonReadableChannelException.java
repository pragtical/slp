import java.nio.channels.NonReadableChannelException;

/**
 * Unchecked exception thrown when an attempt is made to read from a channel that was not originally opened for reading.
 */
public class NonReadableChannelException extends IllegalStateException {

  /**
   * Constructs an instance of this class.
   */
  public NonReadableChannelException();
}
