import java.util.concurrent.locks.StampedLock;

/**
 * A capability-based lock with three modes for controlling read/write access.
 */
public class StampedLock extends Serializable {

  /**
   * Creates a new lock, initially in unlocked state.
   */
  public StampedLock();

  /**
   * Exclusively acquires the lock, blocking if necessary until available.
   * @return a write stamp that can be used to unlock or convert mode
   */
  public long writeLock();

  /**
   * Exclusively acquires the lock if it is immediately available.
   * @return a write stamp that can be used to unlock or convert mode, or zero if the lock is not available
   */
  public long tryWriteLock();

  /**
   * Exclusively acquires the lock if it is available within the given time and the current thread has not been interrupted.
   * @param time the maximum time to wait for the lock
   * @param unit the time unit of the `time` argument
   * @return a write stamp that can be used to unlock or convert mode, or zero if the lock is not available
   * @throws InterruptedException if the current thread is interrupted before acquiring the lock
   */
  public long tryWriteLock(long time, TimeUnit unit);

  /**
   * Exclusively acquires the lock, blocking if necessary until available or the current thread is interrupted.
   * @return a write stamp that can be used to unlock or convert mode
   * @throws InterruptedException if the current thread is interrupted before acquiring the lock
   */
  public long writeLockInterruptibly();

  /**
   * Non-exclusively acquires the lock, blocking if necessary until available.
   * @return a read stamp that can be used to unlock or convert mode
   */
  public long readLock();

  /**
   * Non-exclusively acquires the lock if it is immediately available.
   * @return a read stamp that can be used to unlock or convert mode, or zero if the lock is not available
   */
  public long tryReadLock();

  /**
   * Non-exclusively acquires the lock if it is available within the given time and the current thread has not been interrupted.
   * @param time the maximum time to wait for the lock
   * @param unit the time unit of the `time` argument
   * @return a read stamp that can be used to unlock or convert mode, or zero if the lock is not available
   * @throws InterruptedException if the current thread is interrupted before acquiring the lock
   */
  public long tryReadLock(long time, TimeUnit unit);

  /**
   * Non-exclusively acquires the lock, blocking if necessary until available or the current thread is interrupted.
   * @return a read stamp that can be used to unlock or convert mode
   * @throws InterruptedException if the current thread is interrupted before acquiring the lock
   */
  public long readLockInterruptibly();

  /**
   * Returns a stamp that can later be validated, or zero if exclusively locked.
   * @return a valid optimistic read stamp, or zero if exclusively locked
   */
  public long tryOptimisticRead();

  /**
   * Returns true if the lock has not been exclusively acquired since issuance of the given stamp.
   * @param stamp a stamp
   * @return `true` if the lock has not been exclusively acquired since issuance of the given stamp; else false
   */
  public boolean validate(long stamp);

  /**
   * If the lock state matches the given stamp, releases the exclusive lock.
   * @param stamp a stamp returned by a write-lock operation
   * @throws IllegalMonitorStateException if the stamp does not match the current state of this lock
   */
  public void unlockWrite(long stamp);

  /**
   * If the lock state matches the given stamp, releases the non-exclusive lock.
   * @param stamp a stamp returned by a read-lock operation
   * @throws IllegalMonitorStateException if the stamp does not match the current state of this lock
   */
  public void unlockRead(long stamp);

  /**
   * If the lock state matches the given stamp, releases the corresponding mode of the lock.
   * @param stamp a stamp returned by a lock operation
   * @throws IllegalMonitorStateException if the stamp does not match the current state of this lock
   */
  public void unlock(long stamp);

  /**
   * If the lock state matches the given stamp, atomically performs one of the following actions.
   * @param stamp a stamp
   * @return a valid write stamp, or zero on failure
   */
  public long tryConvertToWriteLock(long stamp);

  /**
   * If the lock state matches the given stamp, atomically performs one of the following actions.
   * @param stamp a stamp
   * @return a valid read stamp, or zero on failure
   */
  public long tryConvertToReadLock(long stamp);

  /**
   * If the lock state matches the given stamp then, atomically, if the stamp represents holding a lock, releases it and returns an observation stamp.
   * @param stamp a stamp
   * @return a valid optimistic read stamp, or zero on failure
   */
  public long tryConvertToOptimisticRead(long stamp);

  /**
   * Releases the write lock if it is held, without requiring a stamp value.
   * @return `true` if the lock was held, else false
   */
  public boolean tryUnlockWrite();

  /**
   * Releases one hold of the read lock if it is held, without requiring a stamp value.
   * @return `true` if the read lock was held, else false
   */
  public boolean tryUnlockRead();

  /**
   * Returns `true` if the lock is currently held exclusively.
   * @return `true` if the lock is currently held exclusively
   */
  public boolean isWriteLocked();

  /**
   * Returns `true` if the lock is currently held non-exclusively.
   * @return `true` if the lock is currently held non-exclusively
   */
  public boolean isReadLocked();

  /**
   * Tells whether a stamp represents holding a lock exclusively.
   * @param stamp a stamp returned by a previous StampedLock operation
   * @return `true` if the stamp was returned by a successful write-lock operation
   */
  public static boolean isWriteLockStamp(long stamp);

  /**
   * Tells whether a stamp represents holding a lock non-exclusively.
   * @param stamp a stamp returned by a previous StampedLock operation
   * @return `true` if the stamp was returned by a successful read-lock operation
   */
  public static boolean isReadLockStamp(long stamp);

  /**
   * Tells whether a stamp represents holding a lock.
   * @param stamp a stamp returned by a previous StampedLock operation
   * @return `true` if the stamp was returned by a successful read-lock or write-lock operation
   */
  public static boolean isLockStamp(long stamp);

  /**
   * Tells whether a stamp represents a successful optimistic read.
   * @param stamp a stamp returned by a previous StampedLock operation
   * @return `true` if the stamp was returned by a successful optimistic read operation, that is, a non-zero return from `#tryOptimisticRead()` or `#tryConvertToOptimisticRead(long)`
   */
  public static boolean isOptimisticReadStamp(long stamp);

  /**
   * Queries the number of read locks held for this lock.
   * @return the number of read locks held
   */
  public int getReadLockCount();

  /**
   * Returns a string identifying this lock, as well as its lock state.
   * @return a string identifying this lock, as well as its lock state
   */
  public String toString();

  /**
   * Returns a plain `Lock` view of this StampedLock in which the `Lock#lock` method is mapped to `#readLock`, and similarly for other methods.
   * @return the lock
   */
  public Lock asReadLock();

  /**
   * Returns a plain `Lock` view of this StampedLock in which the `Lock#lock` method is mapped to `#writeLock`, and similarly for other methods.
   * @return the lock
   */
  public Lock asWriteLock();

  /**
   * Returns a `ReadWriteLock` view of this StampedLock in which the `ReadWriteLock#readLock()` method is mapped to `#asReadLock()`, and `ReadWriteLock#writeLock()` to `#asWriteLock()`.
   * @return the lock
   */
  public ReadWriteLock asReadWriteLock();
}
