import java.nio.channels.SelectableChannel;

/**
 * A channel that can be multiplexed via a `Selector`.
 */
public class SelectableChannel extends AbstractInterruptibleChannel, Channel {

  /**
   * Returns the provider that created this channel.
   * @return The provider that created this channel
   */
  public SelectorProvider provider();

  /**
   * Returns an operation set identifying this channel's supported operations.
   * @return The valid-operation set
   */
  public int validOps();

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
   * @param sel The selector with which this channel is to be registered
   * @param ops The interest set for the resulting key
   * @param att The attachment for the resulting key; may be `null`
   * @throws ClosedChannelException If this channel is closed
   * @throws ClosedSelectorException If the selector is closed
   * @throws IllegalBlockingModeException If this channel is in blocking mode
   * @throws IllegalSelectorException If this channel was not created by the same provider as the given selector
   * @throws CancelledKeyException If this channel is currently registered with the given selector but the corresponding key has already been cancelled
   * @throws IllegalArgumentException If a bit in the `ops` set does not correspond to an operation that is supported by this channel, that is, if `set & ~validOps() != 0`
   * @return A key representing the registration of this channel with the given selector
   */
  public SelectionKey register(Selector sel, int ops, Object att);

  /**
   * Registers this channel with the given selector, returning a selection key.
   * @param sel The selector with which this channel is to be registered
   * @param ops The interest set for the resulting key
   * @throws ClosedChannelException If this channel is closed
   * @throws ClosedSelectorException If the selector is closed
   * @throws IllegalBlockingModeException If this channel is in blocking mode
   * @throws IllegalSelectorException If this channel was not created by the same provider as the given selector
   * @throws CancelledKeyException If this channel is currently registered with the given selector but the corresponding key has already been cancelled
   * @throws IllegalArgumentException If a bit in `ops` does not correspond to an operation that is supported by this channel, that is, if `set & ~validOps() != 0`
   * @return A key representing the registration of this channel with the given selector
   */
  public SelectionKey register(Selector sel, int ops);

  /**
   * Adjusts this channel's blocking mode.
   * @param block If `true` then this channel will be placed in blocking mode; if `false` then it will be placed non-blocking mode
   * @return This selectable channel
   * @throws ClosedChannelException If this channel is closed
   * @throws IllegalBlockingModeException If `block` is `true` and this channel is registered with one or more selectors
   * @throws IOException If an I/O error occurs
   */
  public SelectableChannel configureBlocking(boolean block);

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
}
