import java.util.concurrent.locks.ReentrantReadWriteLock;

/**
 * An implementation of `ReadWriteLock` supporting similar semantics to `ReentrantLock`.
 */
public class ReentrantReadWriteLock extends ReadWriteLock, Serializable {

  /**
   * Creates a new `ReentrantReadWriteLock` with default (nonfair) ordering properties.
   */
  public ReentrantReadWriteLock();

  /**
   * Creates a new `ReentrantReadWriteLock` with the given fairness policy.
   * @param fair `true` if this lock should use a fair ordering policy
   */
  public ReentrantReadWriteLock(boolean fair);

  /**
   * Returns the lock used for writing.
   * @return the lock used for writing
   */
  public ReentrantReadWriteLock.WriteLock writeLock();

  /**
   * Returns the lock used for reading.
   * @return the lock used for reading
   */
  public ReentrantReadWriteLock.ReadLock readLock();

  /**
   * Returns `true` if this lock has fairness set true.
   * @return `true` if this lock has fairness set true
   */
  public boolean isFair();

  /**
   * Queries the number of read locks held for this lock.
   * @return the number of read locks held
   */
  public int getReadLockCount();

  /**
   * Queries if the write lock is held by any thread.
   * @return `true` if any thread holds the write lock and `false` otherwise
   */
  public boolean isWriteLocked();

  /**
   * Queries if the write lock is held by the current thread.
   * @return `true` if the current thread holds the write lock and `false` otherwise
   */
  public boolean isWriteLockedByCurrentThread();

  /**
   * Queries the number of reentrant write holds on this lock by the current thread.
   * @return the number of holds on the write lock by the current thread, or zero if the write lock is not held by the current thread
   */
  public int getWriteHoldCount();

  /**
   * Queries the number of reentrant read holds on this lock by the current thread.
   * @return the number of holds on the read lock by the current thread, or zero if the read lock is not held by the current thread
   */
  public int getReadHoldCount();

  /**
   * Queries whether any threads are waiting to acquire the read or write lock.
   * @return `true` if there may be other threads waiting to acquire the lock
   */
  public boolean hasQueuedThreads();

  /**
   * Queries whether the given thread is waiting to acquire either the read or write lock.
   * @param thread the thread
   * @return `true` if the given thread is queued waiting for this lock
   * @throws NullPointerException if the thread is null
   */
  public boolean hasQueuedThread(Thread thread);

  /**
   * Returns an estimate of the number of threads waiting to acquire either the read or write lock.
   * @return the estimated number of threads waiting for this lock
   */
  public int getQueueLength();

  /**
   * Queries whether any threads are waiting on the given condition associated with the write lock.
   * @param condition the condition
   * @return `true` if there are any waiting threads
   * @throws IllegalMonitorStateException if this lock is not held
   * @throws IllegalArgumentException if the given condition is not associated with this lock
   * @throws NullPointerException if the condition is null
   */
  public boolean hasWaiters(Condition condition);

  /**
   * Returns an estimate of the number of threads waiting on the given condition associated with the write lock.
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
