import java.nio.channels.AsynchronousChannelGroup;

/**
 * A grouping of asynchronous channels for the purpose of resource sharing.
 */
public class AsynchronousChannelGroup {

  /**
   * Returns the provider that created this channel group.
   * @return The provider that created this channel group
   */
  public AsynchronousChannelProvider provider();

  /**
   * Creates an asynchronous channel group with a fixed thread pool.
   * @param nThreads The number of threads in the pool
   * @param threadFactory The factory to use when creating new threads
   * @return A new asynchronous channel group
   * @throws IllegalArgumentException If `nThreads <= 0`
   * @throws IOException If an I/O error occurs
   */
  public static AsynchronousChannelGroup withFixedThreadPool(int nThreads, ThreadFactory threadFactory);

  /**
   * Creates an asynchronous channel group with a given thread pool that creates new threads as needed.
   * @param executor The thread pool for the resulting group
   * @param initialSize A value `>=0` or a negative value for implementation specific default
   * @return A new asynchronous channel group
   * @throws IOException If an I/O error occurs
   */
  public static AsynchronousChannelGroup withCachedThreadPool(ExecutorService executor, int initialSize);

  /**
   * Creates an asynchronous channel group with a given thread pool.
   * @param executor The thread pool for the resulting group
   * @return A new asynchronous channel group
   * @throws IOException If an I/O error occurs
   */
  public static AsynchronousChannelGroup withThreadPool(ExecutorService executor);

  /**
   * Tells whether or not this asynchronous channel group is shutdown.
   * @return `true` if this asynchronous channel group is shutdown or has been marked for shutdown.
   */
  public boolean isShutdown();

  /**
   * Tells whether or not this group has terminated.
   * @return `true` if this group has terminated
   */
  public boolean isTerminated();

  /**
   * Initiates an orderly shutdown of the group.
   */
  public void shutdown();

  /**
   * Shuts down the group and closes all open channels in the group.
   * @throws IOException If an I/O error occurs
   */
  public void shutdownNow();

  /**
   * Awaits termination of the group.
   * @param timeout The maximum time to wait, or zero or less to not wait
   * @param unit The time unit of the timeout argument
   * @return `true` if the group has terminated; `false` if the timeout elapsed before termination
   * @throws InterruptedException If interrupted while waiting
   */
  public boolean awaitTermination(long timeout, TimeUnit unit);
}
