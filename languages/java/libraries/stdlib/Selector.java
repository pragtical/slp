import java.nio.channels.Selector;

/**
 * A multiplexor of `SelectableChannel` objects.
 */
public class Selector extends Closeable {

  /**
   * Opens a selector.
   * @return A new selector
   * @throws IOException If an I/O error occurs
   */
  public static Selector open();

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

  /**
   * Returns this selector's key set.
   * @return This selector's key set
   * @throws ClosedSelectorException If this selector is closed
   */
  public Set<SelectionKey> keys();

  /**
   * Returns this selector's selected-key set.
   * @return This selector's selected-key set
   * @throws ClosedSelectorException If this selector is closed
   */
  public Set<SelectionKey> selectedKeys();

  /**
   * Selects a set of keys whose corresponding channels are ready for I/O operations.
   * @return The number of keys, possibly zero, whose ready-operation sets now indicate readiness for at least one category of operations for which the channel was not previously detected to be ready
   * @throws IOException If an I/O error occurs
   * @throws ClosedSelectorException If this selector is closed
   */
  public int selectNow();

  /**
   * Selects a set of keys whose corresponding channels are ready for I/O operations.
   * @param timeout If positive, block for up to `timeout` milliseconds, more or less, while waiting for a channel to become ready; if zero, block indefinitely; must not be negative
   * @return The number of keys, possibly zero, whose ready-operation sets now indicate readiness for at least one category of operations for which the channel was not previously detected to be ready
   * @throws IOException If an I/O error occurs
   * @throws ClosedSelectorException If this selector is closed
   * @throws IllegalArgumentException If the value of the timeout argument is negative
   */
  public int select(long timeout);

  /**
   * Selects a set of keys whose corresponding channels are ready for I/O operations.
   * @return The number of keys, possibly zero, whose ready-operation sets now indicate readiness for at least one category of operations for which the channel was not previously detected to be ready
   * @throws IOException If an I/O error occurs
   * @throws ClosedSelectorException If this selector is closed
   */
  public int select();

  /**
   * Selects and performs an action on the keys whose corresponding channels are ready for I/O operations.
   * @param action The action to perform
   * @param timeout If positive, block for up to `timeout` milliseconds, more or less, while waiting for a channel to become ready; if zero, block indefinitely; must not be negative
   * @return The number of unique keys consumed, possibly zero
   * @throws IOException If an I/O error occurs
   * @throws ClosedSelectorException If this selector is closed or is closed by the action
   * @throws IllegalArgumentException If the value of the timeout argument is negative
   */
  public int select(Consumer<SelectionKey> action, long timeout);

  /**
   * Selects and performs an action on the keys whose corresponding channels are ready for I/O operations.
   * @param action The action to perform
   * @return The number of unique keys consumed, possibly zero
   * @throws IOException If an I/O error occurs
   * @throws ClosedSelectorException If this selector is closed or is closed by the action
   */
  public int select(Consumer<SelectionKey> action);

  /**
   * Selects and performs an action on the keys whose corresponding channels are ready for I/O operations.
   * @param action The action to perform
   * @return The number of unique keys consumed, possibly zero
   * @throws IOException If an I/O error occurs
   * @throws ClosedSelectorException If this selector is closed or is closed by the action
   */
  public int selectNow(Consumer<SelectionKey> action);

  /**
   * Causes the first selection operation that has not yet returned to return immediately.
   * @return This selector
   */
  public Selector wakeup();

  /**
   * Closes this selector.
   * @throws IOException If an I/O error occurs
   */
  public void close();
}
