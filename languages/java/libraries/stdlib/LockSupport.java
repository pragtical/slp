import java.util.concurrent.locks.LockSupport;

/**
 * Basic thread blocking primitives for creating locks and other synchronization classes.
 */
public class LockSupport {

  /**
   * Sets the object to be returned by invocations of `getBlocker` for the current thread.
   * @param blocker the blocker object
   */
  public static void setCurrentBlocker(Object blocker);

  /**
   * Makes available the permit for the given thread, if it was not already available.
   * @param thread the thread to unpark, or `null`, in which case this operation has no effect
   */
  public static void unpark(Thread thread);

  /**
   * Disables the current thread for thread scheduling purposes unless the permit is available.
   * @param blocker the synchronization object responsible for this thread parking
   */
  public static void park(Object blocker);

  /**
   * Disables the current thread for thread scheduling purposes, for up to the specified waiting time, unless the permit is available.
   * @param blocker the synchronization object responsible for this thread parking
   * @param nanos the maximum number of nanoseconds to wait
   */
  public static void parkNanos(Object blocker, long nanos);

  /**
   * Disables the current thread for thread scheduling purposes, until the specified deadline, unless the permit is available.
   * @param blocker the synchronization object responsible for this thread parking
   * @param deadline the absolute time, in milliseconds from the Epoch, to wait until
   */
  public static void parkUntil(Object blocker, long deadline);

  /**
   * Returns the blocker object supplied to the most recent invocation of a park method that has not yet unblocked, or null if not blocked.
   * @param t the thread
   * @return the blocker
   * @throws NullPointerException if argument is null
   */
  public static Object getBlocker(Thread t);

  /**
   * Disables the current thread for thread scheduling purposes unless the permit is available.
   */
  public static void park();

  /**
   * Disables the current thread for thread scheduling purposes, for up to the specified waiting time, unless the permit is available.
   * @param nanos the maximum number of nanoseconds to wait
   */
  public static void parkNanos(long nanos);

  /**
   * Disables the current thread for thread scheduling purposes, until the specified deadline, unless the permit is available.
   * @param deadline the absolute time, in milliseconds from the Epoch, to wait until
   */
  public static void parkUntil(long deadline);
}
