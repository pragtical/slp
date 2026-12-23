import java.nio.channels.IllegalChannelGroupException;

/**
 * Unchecked exception thrown when an attempt is made to open a channel in a group that was not created by the same provider.
 */
public class IllegalChannelGroupException extends IllegalArgumentException {

  /**
   * Constructs an instance of this class.
   */
  public IllegalChannelGroupException();
}
