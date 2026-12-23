import java.nio.channels.spi.AbstractSelector;

/**
 * Base implementation class for selectors.
 */
public class AbstractSelector extends Selector {

  /**
   * Closes this selector.
   * @throws IOException If an I/O error occurs
   */
  public void close();

  /**
   * Tells whether or not this selector is open.
   * @return `true` if, and only if, this selector is open
   */
  public boolean isOpen();

  /**
   * Returns the provider that created this channel.
   * @return The provider that created this channel
   */
  public SelectorProvider provider();
}
