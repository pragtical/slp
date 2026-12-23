import java.nio.channels.SelectionKey;

/**
 * A token representing the registration of a `SelectableChannel` with a `Selector`.
 */
public class SelectionKey {

  /**
   * Returns the channel for which this key was created.
   * @return This key's channel
   */
  public SelectableChannel channel();

  /**
   * Returns the selector for which this key was created.
   * @return This key's selector
   */
  public Selector selector();

  /**
   * Tells whether or not this key is valid.
   * @return `true` if, and only if, this key is valid
   */
  public boolean isValid();

  /**
   * Requests that the registration of this key's channel with its selector be cancelled.
   */
  public void cancel();

  /**
   * Retrieves this key's interest set.
   * @return This key's interest set
   * @throws CancelledKeyException If this key has been cancelled
   */
  public int interestOps();

  /**
   * Sets this key's interest set to the given value.
   * @param ops The new interest set
   * @return This selection key
   * @throws IllegalArgumentException If a bit in the set does not correspond to an operation that is supported by this key's channel, that is, if `(ops & ~channel().validOps()) != 0`
   * @throws CancelledKeyException If this key has been cancelled
   */
  public SelectionKey interestOps(int ops);

  /**
   * Atomically sets this key's interest set to the bitwise union ("or") of the existing interest set and the given value.
   * @param ops The interest set to apply
   * @return The previous interest set
   * @throws IllegalArgumentException If a bit in the set does not correspond to an operation that is supported by this key's channel, that is, if `(ops & ~channel().validOps()) != 0`
   * @throws CancelledKeyException If this key has been cancelled
   */
  public int interestOpsOr(int ops);

  /**
   * Atomically sets this key's interest set to the bitwise intersection ("and") of the existing interest set and the given value.
   * @param ops The interest set to apply
   * @return The previous interest set
   * @throws CancelledKeyException If this key has been cancelled
   */
  public int interestOpsAnd(int ops);

  /**
   * Retrieves this key's ready-operation set.
   * @return This key's ready-operation set
   * @throws CancelledKeyException If this key has been cancelled
   */
  public int readyOps();

  /**
   * Operation-set bit for read operations.
   */
  public static final int OP_READ;

  /**
   * Operation-set bit for write operations.
   */
  public static final int OP_WRITE;

  /**
   * Operation-set bit for socket-connect operations.
   */
  public static final int OP_CONNECT;

  /**
   * Operation-set bit for socket-accept operations.
   */
  public static final int OP_ACCEPT;

  /**
   * Tests whether this key's channel is ready for reading.
   * @return `true` if, and only if, `readyOps() & OP_READ` is nonzero
   * @throws CancelledKeyException If this key has been cancelled
   */
  public boolean isReadable();

  /**
   * Tests whether this key's channel is ready for writing.
   * @return `true` if, and only if, `readyOps() & OP_WRITE` is nonzero
   * @throws CancelledKeyException If this key has been cancelled
   */
  public boolean isWritable();

  /**
   * Tests whether this key's channel has either finished, or failed to finish, its socket-connection operation.
   * @return `true` if, and only if, `readyOps() & OP_CONNECT` is nonzero
   * @throws CancelledKeyException If this key has been cancelled
   */
  public boolean isConnectable();

  /**
   * Tests whether this key's channel is ready to accept a new socket connection.
   * @return `true` if, and only if, `readyOps() & OP_ACCEPT` is nonzero
   * @throws CancelledKeyException If this key has been cancelled
   */
  public boolean isAcceptable();

  /**
   * Attaches the given object to this key.
   * @param ob The object to be attached; may be `null`
   * @return The previously-attached object, if any, otherwise `null`
   */
  public Object attach(Object ob);

  /**
   * Retrieves the current attachment.
   * @return The object currently attached to this key, or `null` if there is no attachment
   */
  public Object attachment();
}
