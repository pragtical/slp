import java.nio.channels.ShutdownChannelGroupException;

/**
 * Unchecked exception thrown when an attempt is made to construct a channel in a group that is shutdown or the completion handler for an I/O operation cannot be invoked because the channel group has terminated.
 */
public class ShutdownChannelGroupException extends IllegalStateException {

  /**
   * Constructs an instance of this class.
   */
  public ShutdownChannelGroupException();
}
