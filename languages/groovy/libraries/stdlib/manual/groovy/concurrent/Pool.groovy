import groovy.concurrent.Pool;

/** Use `groovy.concurrent.Pool` to access these members. */
class Pool {

  /** Returns the underlying ForkJoinPool, if this pool is backed by one. Required for parallel stream isolation. */
  ForkJoinPool asForkJoinPool();

  /** Shuts down the pool. Equivalent to shutdown(). */
  void close();

  /** Creates a pool sized to Runtime.availableProcessors(), suitable for CPU-bound work. */
  static Pool cpu();

  /** Returns the pool bound to the current scope, the pool carried by the current worker thread, or null. */
  static Pool current();

  /** Creates a fixed-size thread pool with daemon threads. */
  static Pool fixed(int size);

  /** Returns the approximate number of threads actively executing tasks. */
  int getActiveCount();

  /** Returns the configured pool size. For virtual thread pools, returns Integer.MAX_VALUE. */
  int getPoolSize();

  /** Creates a larger pool suitable for I/O-bound or blocking operations. */
  static Pool io();

  /** Initiates an orderly shutdown. Previously submitted tasks are executed, but no new tasks will be accepted. */
  void shutdown();

  /** Returns true if this pool uses virtual threads. */
  boolean usesVirtualThreads();

  /** Creates a virtual-thread-per-task pool (JDK 21+). */
  static Pool virtual();

  /** Executes the supplier with the given pool as current, restoring the previous binding afterwards. */
  <T> public static T withCurrent(Pool pool, Supplier<T> supplier);

}
