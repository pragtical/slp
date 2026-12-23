import java.nio.channels.IllegalBlockingModeException;

/**
 * Unchecked exception thrown when a blocking-mode-specific operation is invoked upon a channel in the incorrect blocking mode.
 */
public class IllegalBlockingModeException extends IllegalStateException {

  /**
   * Constructs an instance of this class.
   */
  public IllegalBlockingModeException();
}
