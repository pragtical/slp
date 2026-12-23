import java.nio.channels.IllegalSelectorException;

/**
 * Unchecked exception thrown when an attempt is made to register a channel with a selector that was not created by the provider that created the channel.
 */
public class IllegalSelectorException extends IllegalArgumentException {

  /**
   * Constructs an instance of this class.
   */
  public IllegalSelectorException();
}
