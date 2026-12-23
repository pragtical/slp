import java.nio.channels.spi.AsynchronousChannelProvider;

/**
 * Service-provider class for asynchronous channels.
 */
public class AsynchronousChannelProvider {

  /**
   * Returns the system-wide default asynchronous channel provider for this invocation of the Java virtual machine.
   * @return The system-wide default AsynchronousChannel provider
   */
  public static AsynchronousChannelProvider provider();

  /**
   * Constructs a new asynchronous channel group with a fixed thread pool.
   * @param nThreads The number of threads in the pool
   * @param threadFactory The factory to use when creating new threads
   * @return A new asynchronous channel group
   * @throws IllegalArgumentException If `nThreads <= 0`
   * @throws IOException If an I/O error occurs
   */
  public AsynchronousChannelGroup openAsynchronousChannelGroup(int nThreads, ThreadFactory threadFactory);

  /**
   * Constructs a new asynchronous channel group with the given thread pool.
   * @param executor The thread pool
   * @param initialSize A value `>=0` or a negative value for implementation specific default
   * @return A new asynchronous channel group
   * @throws IOException If an I/O error occurs
   */
  public AsynchronousChannelGroup openAsynchronousChannelGroup(ExecutorService executor, int initialSize);

  /**
   * Opens an asynchronous server-socket channel.
   * @param group The group to which the channel is bound, or `null` to bind to the default group
   * @return The new channel
   * @throws IllegalChannelGroupException If the provider that created the group differs from this provider
   * @throws ShutdownChannelGroupException The group is shutdown
   * @throws IOException If an I/O error occurs
   */
  public AsynchronousServerSocketChannel openAsynchronousServerSocketChannel(AsynchronousChannelGroup group);

  /**
   * Opens an asynchronous socket channel.
   * @param group The group to which the channel is bound, or `null` to bind to the default group
   * @return The new channel
   * @throws IllegalChannelGroupException If the provider that created the group differs from this provider
   * @throws ShutdownChannelGroupException The group is shutdown
   * @throws IOException If an I/O error occurs
   */
  public AsynchronousSocketChannel openAsynchronousSocketChannel(AsynchronousChannelGroup group);
}
