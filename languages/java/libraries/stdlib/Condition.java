import java.util.concurrent.locks.Condition;

/**
 * `Condition` factors out the `Object` monitor methods (`wait`, `notify` and `notifyAll`) into distinct objects to give the effect of having multiple wait-sets per object, by combining them with the use of arbitrary `Lock` implementations.
 */
public interface Condition {

  /**
   * Causes the current thread to wait until it is signalled or `interrupted`.
   * @throws InterruptedException if the current thread is interrupted (and interruption of thread suspension is supported)
   */
  public void await();

  /**
   * Causes the current thread to wait until it is signalled.
   */
  public void awaitUninterruptibly();

  /**
   * Causes the current thread to wait until it is signalled or interrupted, or the specified waiting time elapses.
   * @param nanosTimeout the maximum time to wait, in nanoseconds
   * @throws InterruptedException if the current thread is interrupted (and interruption of thread suspension is supported)
   */
  public long awaitNanos(long nanosTimeout);

  /**
   * Causes the current thread to wait until it is signalled or interrupted, or the specified waiting time elapses.
   * @param time the maximum time to wait
   * @param unit the time unit of the `time` argument
   * @return `false` if the waiting time detectably elapsed before return from the method, else `true`
   * @throws InterruptedException if the current thread is interrupted (and interruption of thread suspension is supported)
   */
  public boolean await(long time, TimeUnit unit);

  /**
   * Causes the current thread to wait until it is signalled or interrupted, or the specified deadline elapses.
   * @param deadline the absolute time to wait until
   * @return `false` if the deadline has elapsed upon return, else `true`
   * @throws InterruptedException if the current thread is interrupted (and interruption of thread suspension is supported)
   */
  public boolean awaitUntil(Date deadline);

  /**
   * Wakes up one waiting thread.
   */
  public void signal();

  /**
   * Wakes up all waiting threads.
   */
  public void signalAll();
}
