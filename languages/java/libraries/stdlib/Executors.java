import java.util.concurrent.Executors;

/**
 * Factory and utility methods for `Executor`, `ExecutorService`, `ScheduledExecutorService`, `ThreadFactory`, and `Callable` classes defined in this package.
 */
public class Executors {

  /**
   * Creates a thread pool that reuses a fixed number of threads operating off a shared unbounded queue.
   * @param nThreads the number of threads in the pool
   * @return the newly created thread pool
   * @throws IllegalArgumentException if `nThreads <= 0`
   */
  public static ExecutorService newFixedThreadPool(int nThreads);

  /**
   * Creates a thread pool that maintains enough threads to support the given parallelism level, and may use multiple queues to reduce contention.
   * @param parallelism the targeted parallelism level
   * @return the newly created thread pool
   * @throws IllegalArgumentException if `parallelism <= 0`
   */
  public static ExecutorService newWorkStealingPool(int parallelism);

  /**
   * Creates a work-stealing thread pool using the number of `available processors` as its target parallelism level.
   * @return the newly created thread pool
   */
  public static ExecutorService newWorkStealingPool();

  /**
   * Creates a thread pool that reuses a fixed number of threads operating off a shared unbounded queue, using the provided ThreadFactory to create new threads when needed.
   * @param nThreads the number of threads in the pool
   * @param threadFactory the factory to use when creating new threads
   * @return the newly created thread pool
   * @throws NullPointerException if threadFactory is null
   * @throws IllegalArgumentException if `nThreads <= 0`
   */
  public static ExecutorService newFixedThreadPool(int nThreads, ThreadFactory threadFactory);

  /**
   * Creates an Executor that uses a single worker thread operating off an unbounded queue.
   * @return the newly created single-threaded Executor
   */
  public static ExecutorService newSingleThreadExecutor();

  /**
   * Creates an Executor that uses a single worker thread operating off an unbounded queue, and uses the provided ThreadFactory to create a new thread when needed.
   * @param threadFactory the factory to use when creating new threads
   * @return the newly created single-threaded Executor
   * @throws NullPointerException if threadFactory is null
   */
  public static ExecutorService newSingleThreadExecutor(ThreadFactory threadFactory);

  /**
   * Creates a thread pool that creates new threads as needed, but will reuse previously constructed threads when they are available.
   * @return the newly created thread pool
   */
  public static ExecutorService newCachedThreadPool();

  /**
   * Creates a thread pool that creates new threads as needed, but will reuse previously constructed threads when they are available, and uses the provided ThreadFactory to create new threads when needed.
   * @param threadFactory the factory to use when creating new threads
   * @return the newly created thread pool
   * @throws NullPointerException if threadFactory is null
   */
  public static ExecutorService newCachedThreadPool(ThreadFactory threadFactory);

  /**
   * Creates an Executor that starts a new Thread for each task.
   * @param threadFactory the factory to use when creating new threads
   * @return a new executor that creates a new Thread for each task
   * @throws NullPointerException if threadFactory is null
   */
  public static ExecutorService newThreadPerTaskExecutor(ThreadFactory threadFactory);

  /**
   * Creates an Executor that starts a new virtual Thread for each task.
   * @return a new executor that creates a new virtual Thread for each task
   */
  public static ExecutorService newVirtualThreadPerTaskExecutor();

  /**
   * Creates a single-threaded executor that can schedule commands to run after a given delay, or to execute periodically.
   * @return the newly created scheduled executor
   */
  public static ScheduledExecutorService newSingleThreadScheduledExecutor();

  /**
   * Creates a single-threaded executor that can schedule commands to run after a given delay, or to execute periodically.
   * @param threadFactory the factory to use when creating new threads
   * @return the newly created scheduled executor
   * @throws NullPointerException if threadFactory is null
   */
  public static ScheduledExecutorService newSingleThreadScheduledExecutor(ThreadFactory threadFactory);

  /**
   * Creates a fixed-size thread pool that can schedule commands to run after a given delay, or to execute periodically.
   * @param corePoolSize the number of threads to keep in the pool, even if they are idle
   * @return the newly created scheduled thread pool
   * @throws IllegalArgumentException if `corePoolSize < 0`
   */
  public static ScheduledExecutorService newScheduledThreadPool(int corePoolSize);

  /**
   * Creates a fixed-size thread pool that can schedule commands to run after a given delay, or to execute periodically.
   * @param corePoolSize the number of threads to keep in the pool, even if they are idle
   * @param threadFactory the factory to use when the executor creates a new thread
   * @return the newly created scheduled thread pool
   * @throws IllegalArgumentException if `corePoolSize < 0`
   * @throws NullPointerException if threadFactory is null
   */
  public static ScheduledExecutorService newScheduledThreadPool(int corePoolSize, ThreadFactory threadFactory);

  /**
   * Returns an object that delegates all defined `ExecutorService` methods to the given executor, but not any other methods that might otherwise be accessible using casts.
   * @param executor the underlying implementation
   * @return an `ExecutorService` instance
   * @throws NullPointerException if executor null
   */
  public static ExecutorService unconfigurableExecutorService(ExecutorService executor);

  /**
   * Returns an object that delegates all defined `ScheduledExecutorService` methods to the given executor, but not any other methods that might otherwise be accessible using casts.
   * @param executor the underlying implementation
   * @return a `ScheduledExecutorService` instance
   * @throws NullPointerException if executor null
   */
  public static ScheduledExecutorService unconfigurableScheduledExecutorService(ScheduledExecutorService executor);

  /**
   * Returns a default thread factory used to create new threads.
   * @return a thread factory
   */
  public static ThreadFactory defaultThreadFactory();

  /**
   * Returns a thread factory used to create new threads that have the current context class loader as the context class loader.
   * @return a thread factory
   */
  public static ThreadFactory privilegedThreadFactory();

  /**
   * Returns a `Callable` object that, when called, runs the given task and returns the given result.
   * @param task the task to run
   * @param result the result to return
   * @return a callable object
   * @throws NullPointerException if task null
   */
  public static Callable<T> callable(Runnable task, T result);

  /**
   * Returns a `Callable` object that, when called, runs the given task and returns `null`.
   * @param task the task to run
   * @return a callable object
   * @throws NullPointerException if task null
   */
  public static Callable<Object> callable(Runnable task);

  /**
   * Returns a `Callable` object that, when called, runs the given privileged action and returns its result.
   * @param action the privileged action to run
   * @return a callable object
   * @throws NullPointerException if action null
   */
  public static Callable<Object> callable(PrivilegedAction<?> action);

  /**
   * Returns a `Callable` object that, when called, runs the given privileged exception action and returns its result.
   * @param action the privileged exception action to run
   * @return a callable object
   * @throws NullPointerException if action null
   */
  public static Callable<Object> callable(PrivilegedExceptionAction<?> action);

  /**
   * Returns a `Callable` object that will, when called, execute the given `callable` and return its result.
   * @param callable the underlying task
   * @return a callable object
   * @throws NullPointerException if callable null
   */
  public static Callable<T> privilegedCallable(Callable<T> callable);

  /**
   * Returns a `Callable` object that will, when called, execute the given `callable` with the current context class loader as the context class loader.
   * @param callable the underlying task
   * @return a callable object
   * @throws NullPointerException if callable null
   */
  public static Callable<T> privilegedCallableUsingCurrentClassLoader(Callable<T> callable);
}
