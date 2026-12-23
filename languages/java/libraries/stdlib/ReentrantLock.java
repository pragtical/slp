import java.util.concurrent.locks.ReentrantLock;

/**
 * A reentrant mutual exclusion `Lock` with the same basic behavior and semantics as the implicit monitor lock accessed using `synchronized` methods and statements, but with extended capabilities.
 */
public class ReentrantLock extends Lock, Serializable {

  /**
   * Creates an instance of `ReentrantLock`.
   */
  public ReentrantLock();

  /**
   * Creates an instance of `ReentrantLock` with the given fairness policy.
   * @param fair `true` if this lock should use a fair ordering policy
   */
  public ReentrantLock(boolean fair);

  /**
   * Acquires the lock.
   */
  public void lock();

  /**
   * Acquires the lock unless the current thread is `interrupted`.
   * @throws InterruptedException if the current thread is interrupted
   */
  public void lockInterruptibly();

  /**
   * Acquires the lock only if it is not held by another thread at the time of invocation.
   * @return `true` if the lock was free and was acquired by the current thread, or the lock was already held by the current thread; and `false` otherwise
   */
  public boolean tryLock();

  /**
   * Acquires the lock if it is not held by another thread within the given waiting time and the current thread has not been `interrupted`.
   * @param timeout the time to wait for the lock
   * @param unit the time unit of the timeout argument
   * @return `true` if the lock was free and was acquired by the current thread, or the lock was already held by the current thread; and `false` if the waiting time elapsed before the lock could be acquired
   * @throws InterruptedException if the current thread is interrupted
   * @throws NullPointerException if the time unit is null
   */
  public boolean tryLock(long timeout, TimeUnit unit);

  /**
   * Attempts to release this lock.
   * @throws IllegalMonitorStateException if the current thread does not hold this lock
   */
  public void unlock();

  /**
   * Returns a `Condition` instance for use with this `Lock` instance.
   * @return the Condition object
   */
  public Condition newCondition();

  /**
   * Queries the number of holds on this lock by the current thread.
   * @return the number of holds on this lock by the current thread, or zero if this lock is not held by the current thread
   */
  public int getHoldCount();

  /**
   * Queries if this lock is held by the current thread.
   * @return `true` if current thread holds this lock and `false` otherwise
   */
  public boolean isHeldByCurrentThread();

  /**
   * Queries if this lock is held by any thread.
   * @return `true` if any thread holds this lock and `false` otherwise
   */
  public boolean isLocked();

  /**
   * Returns `true` if this lock has fairness set true.
   * @return `true` if this lock has fairness set true
   */
  public boolean isFair();

  /**
   * Queries whether any threads are waiting to acquire this lock.
   * @return `true` if there may be other threads waiting to acquire the lock
   */
  public boolean hasQueuedThreads();

  /**
   * Queries whether the given thread is waiting to acquire this lock.
   * @param thread the thread
   * @return `true` if the given thread is queued waiting for this lock
   * @throws NullPointerException if the thread is null
   */
  public boolean hasQueuedThread(Thread thread);

  /**
   * Returns an estimate of the number of threads waiting to acquire this lock.
   * @return the estimated number of threads waiting for this lock
   */
  public int getQueueLength();

  /**
   * Queries whether any threads are waiting on the given condition associated with this lock.
   * @param condition the condition
   * @return `true` if there are any waiting threads
   * @throws IllegalMonitorStateException if this lock is not held
   * @throws IllegalArgumentException if the given condition is not associated with this lock
   * @throws NullPointerException if the condition is null
   */
  public boolean hasWaiters(Condition condition);

  /**
   * Returns an estimate of the number of threads waiting on the given condition associated with this lock.
   * @param condition the condition
   * @return the estimated number of waiting threads
   * @throws IllegalMonitorStateException if this lock is not held
   * @throws IllegalArgumentException if the given condition is not associated with this lock
   * @throws NullPointerException if the condition is null
   */
  public int getWaitQueueLength(Condition condition);

  /**
   * Returns a string identifying this lock, as well as its lock state.
   * @return a string identifying this lock, as well as its lock state
   */
  public String toString();
}
