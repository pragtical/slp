import java.nio.channels.spi.AbstractSelectableChannel;

/**
 * Base implementation class for selectable channels.
 */
public class AbstractSelectableChannel extends SelectableChannel {

  /**
   * Returns the provider that created this channel.
   * @return The provider that created this channel
   */
  public SelectorProvider provider();

  /**
   * Tells whether or not this channel is currently registered with any selectors.
   * @return `true` if, and only if, this channel is registered
   */
  public boolean isRegistered();

  /**
   * Retrieves the key representing the channel's registration with the given selector.
   * @param sel The selector
   * @return The key returned when this channel was last registered with the given selector, or `null` if this channel is not currently registered with that selector
   */
  public SelectionKey keyFor(Selector sel);

  /**
   * Registers this channel with the given selector, returning a selection key.
   */
  public SelectionKey register(Selector sel, int ops, Object att);

  /**
   * Tells whether or not every I/O operation on this channel will block until it completes.
   * @return `true` if, and only if, this channel is in blocking mode
   */
  public boolean isBlocking();

  /**
   * Retrieves the object upon which the `configureBlocking` and `register` methods synchronize.
   * @return The blocking-mode lock object
   */
  public Object blockingLock();

  /**
   * Adjusts this channel's blocking mode.
   */
  public SelectableChannel configureBlocking(boolean block);
}
