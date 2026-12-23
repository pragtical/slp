import java.util.concurrent.Semaphore;

/**
 * A counting semaphore.
 */
public class Semaphore extends Serializable {

  /**
   * Creates a `Semaphore` with the given number of permits and nonfair fairness setting.
   * @param permits the initial number of permits available. This value may be negative, in which case releases must occur before any acquires will be granted.
   */
  public Semaphore(int permits);

  /**
   * Creates a `Semaphore` with the given number of permits and the given fairness setting.
   * @param permits the initial number of permits available. This value may be negative, in which case releases must occur before any acquires will be granted.
   * @param fair `true` if this semaphore will guarantee first-in first-out granting of permits under contention, else `false`
   */
  public Semaphore(int permits, boolean fair);

  /**
   * Acquires a permit from this semaphore, blocking until one is available, or the thread is `interrupted`.
   * @throws InterruptedException if the current thread is interrupted
   */
  public void acquire();

  /**
   * Acquires a permit from this semaphore, blocking until one is available.
   */
  public void acquireUninterruptibly();

  /**
   * Acquires a permit from this semaphore, only if one is available at the time of invocation.
   * @return `true` if a permit was acquired and `false` otherwise
   */
  public boolean tryAcquire();

  /**
   * Acquires a permit from this semaphore, if one becomes available within the given waiting time and the current thread has not been `interrupted`.
   * @param timeout the maximum time to wait for a permit
   * @param unit the time unit of the `timeout` argument
   * @return `true` if a permit was acquired and `false` if the waiting time elapsed before a permit was acquired
   * @throws InterruptedException if the current thread is interrupted
   */
  public boolean tryAcquire(long timeout, TimeUnit unit);

  /**
   * Releases a permit, returning it to the semaphore.
   */
  public void release();

  /**
   * Acquires the given number of permits from this semaphore, blocking until all are available, or the thread is `interrupted`.
   * @param permits the number of permits to acquire
   * @throws InterruptedException if the current thread is interrupted
   * @throws IllegalArgumentException if `permits` is negative
   */
  public void acquire(int permits);

  /**
   * Acquires the given number of permits from this semaphore, blocking until all are available.
   * @param permits the number of permits to acquire
   * @throws IllegalArgumentException if `permits` is negative
   */
  public void acquireUninterruptibly(int permits);

  /**
   * Acquires the given number of permits from this semaphore, only if all are available at the time of invocation.
   * @param permits the number of permits to acquire
   * @return `true` if the permits were acquired and `false` otherwise
   * @throws IllegalArgumentException if `permits` is negative
   */
  public boolean tryAcquire(int permits);

  /**
   * Acquires the given number of permits from this semaphore, if all become available within the given waiting time and the current thread has not been `interrupted`.
   * @param permits the number of permits to acquire
   * @param timeout the maximum time to wait for the permits
   * @param unit the time unit of the `timeout` argument
   * @return `true` if all permits were acquired and `false` if the waiting time elapsed before all permits were acquired
   * @throws InterruptedException if the current thread is interrupted
   * @throws IllegalArgumentException if `permits` is negative
   */
  public boolean tryAcquire(int permits, long timeout, TimeUnit unit);

  /**
   * Releases the given number of permits, returning them to the semaphore.
   * @param permits the number of permits to release
   * @throws IllegalArgumentException if `permits` is negative
   */
  public void release(int permits);

  /**
   * Returns the current number of permits available in this semaphore.
   * @return the number of permits available in this semaphore
   */
  public int availablePermits();

  /**
   * Acquires and returns all permits that are immediately available, or if negative permits are available, releases them.
   * @return the number of permits acquired or, if negative, the number released
   */
  public int drainPermits();

  /**
   * Returns `true` if this semaphore has fairness set true.
   * @return `true` if this semaphore has fairness set true
   */
  public boolean isFair();

  /**
   * Queries whether any threads are waiting to acquire.
   * @return `true` if there may be other threads waiting to acquire the lock
   */
  public boolean hasQueuedThreads();

  /**
   * Returns an estimate of the number of threads waiting to acquire.
   * @return the estimated number of threads waiting for this lock
   */
  public int getQueueLength();

  /**
   * Returns a string identifying this semaphore, as well as its state.
   * @return a string identifying this semaphore, as well as its state
   */
  public String toString();
}
