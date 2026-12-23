import java.nio.channels.NonWritableChannelException;

/**
 * Unchecked exception thrown when an attempt is made to write to a channel that was not originally opened for writing.
 */
public class NonWritableChannelException extends IllegalStateException {

  /**
   * Constructs an instance of this class.
   */
  public NonWritableChannelException();
}
