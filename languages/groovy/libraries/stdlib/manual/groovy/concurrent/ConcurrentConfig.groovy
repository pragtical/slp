import groovy.concurrent.ConcurrentConfig;

/** Use `groovy.concurrent.ConcurrentConfig` to access these members. */
class ConcurrentConfig {

  /** Returns the default parallelism level. */
  static int getDefaultParallelism();

  /** Returns the global default pool. If none has been set, creates one based on current configuration: a virtual-thread pool if preferVirtualThreads() is true, otherwise a fixed pool sized by getDefaultParallelism(). */
  static Pool getDefaultPool();

  /** Returns true if virtual threads should be preferred. */
  static boolean preferVirtualThreads();

  /** Sets the default parallelism level programmatically. Pass 0 or a negative value to reset to the default. */
  static void setDefaultParallelism(int size);

  /** Sets the global default pool. Pass null to reset. */
  static void setDefaultPool(Pool pool);

}
