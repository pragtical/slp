import java.util.concurrent.locks.Lock;

/**
 * `Lock` implementations provide more extensive locking operations than can be obtained using `synchronized` methods and statements.
 */
public interface Lock {

  /**
   * Acquires the lock.
   */
  public void lock();

  /**
   * Acquires the lock unless the current thread is `interrupted`.
   * @throws InterruptedException if the current thread is interrupted while acquiring the lock (and interruption of lock acquisition is supported)
   */
  public void lockInterruptibly();

  /**
   * Acquires the lock only if it is free at the time of invocation.
   * @return `true` if the lock was acquired and `false` otherwise
   */
  public boolean tryLock();

  /**
   * Acquires the lock if it is free within the given waiting time and the current thread has not been `interrupted`.
   * @param time the maximum time to wait for the lock
   * @param unit the time unit of the `time` argument
   * @return `true` if the lock was acquired and `false` if the waiting time elapsed before the lock was acquired
   * @throws InterruptedException if the current thread is interrupted while acquiring the lock (and interruption of lock acquisition is supported)
   */
  public boolean tryLock(long time, TimeUnit unit);

  /**
   * Releases the lock.
   */
  public void unlock();

  /**
   * Returns a new `Condition` instance that is bound to this `Lock` instance.
   * @return A new `Condition` instance for this `Lock` instance
   * @throws UnsupportedOperationException if this `Lock` implementation does not support conditions
   */
  public Condition newCondition();
}
