import java.nio.channels.spi.AbstractSelectionKey;

/**
 * Base implementation class for selection keys.
 */
public class AbstractSelectionKey extends SelectionKey {

  /**
   * Tells whether or not this key is valid.
   * @return `true` if, and only if, this key is valid
   */
  public boolean isValid();

  /**
   * Cancels this key.
   */
  public void cancel();
}
