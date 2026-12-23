import java.util.concurrent.locks.AbstractQueuedSynchronizer;

/**
 * Provides a framework for implementing blocking locks and related synchronizers (semaphores, events, etc) that rely on first-in-first-out (FIFO) wait queues.
 */
public class AbstractQueuedSynchronizer extends AbstractOwnableSynchronizer, Serializable {

  /**
   * Acquires in exclusive mode, ignoring interrupts.
   * @param arg the acquire argument. This value is conveyed to `#tryAcquire` but is otherwise uninterpreted and can represent anything you like.
   */
  public void acquire(int arg);

  /**
   * Acquires in exclusive mode, aborting if interrupted.
   * @param arg the acquire argument. This value is conveyed to `#tryAcquire` but is otherwise uninterpreted and can represent anything you like.
   * @throws InterruptedException if the current thread is interrupted
   */
  public void acquireInterruptibly(int arg);

  /**
   * Attempts to acquire in exclusive mode, aborting if interrupted, and failing if the given timeout elapses.
   * @param arg the acquire argument. This value is conveyed to `#tryAcquire` but is otherwise uninterpreted and can represent anything you like.
   * @param nanosTimeout the maximum number of nanoseconds to wait
   * @return `true` if acquired; `false` if timed out
   * @throws InterruptedException if the current thread is interrupted
   */
  public boolean tryAcquireNanos(int arg, long nanosTimeout);

  /**
   * Releases in exclusive mode.
   * @param arg the release argument. This value is conveyed to `#tryRelease` but is otherwise uninterpreted and can represent anything you like.
   * @return the value returned from `#tryRelease`
   */
  public boolean release(int arg);

  /**
   * Acquires in shared mode, ignoring interrupts.
   * @param arg the acquire argument. This value is conveyed to `#tryAcquireShared` but is otherwise uninterpreted and can represent anything you like.
   */
  public void acquireShared(int arg);

  /**
   * Acquires in shared mode, aborting if interrupted.
   * @param arg the acquire argument. This value is conveyed to `#tryAcquireShared` but is otherwise uninterpreted and can represent anything you like.
   * @throws InterruptedException if the current thread is interrupted
   */
  public void acquireSharedInterruptibly(int arg);

  /**
   * Attempts to acquire in shared mode, aborting if interrupted, and failing if the given timeout elapses.
   * @param arg the acquire argument. This value is conveyed to `#tryAcquireShared` but is otherwise uninterpreted and can represent anything you like.
   * @param nanosTimeout the maximum number of nanoseconds to wait
   * @return `true` if acquired; `false` if timed out
   * @throws InterruptedException if the current thread is interrupted
   */
  public boolean tryAcquireSharedNanos(int arg, long nanosTimeout);

  /**
   * Releases in shared mode.
   * @param arg the release argument. This value is conveyed to `#tryReleaseShared` but is otherwise uninterpreted and can represent anything you like.
   * @return the value returned from `#tryReleaseShared`
   */
  public boolean releaseShared(int arg);

  /**
   * Queries whether any threads are waiting to acquire.
   * @return `true` if there may be other threads waiting to acquire
   */
  public boolean hasQueuedThreads();

  /**
   * Queries whether any threads have ever contended to acquire this synchronizer; that is, if an acquire method has ever blocked.
   * @return `true` if there has ever been contention
   */
  public boolean hasContended();

  /**
   * Returns the first (longest-waiting) thread in the queue, or `null` if no threads are currently queued.
   * @return the first (longest-waiting) thread in the queue, or `null` if no threads are currently queued
   */
  public Thread getFirstQueuedThread();

  /**
   * Returns true if the given thread is currently queued.
   * @param thread the thread
   * @return `true` if the given thread is on the queue
   * @throws NullPointerException if the thread is null
   */
  public boolean isQueued(Thread thread);

  /**
   * Queries whether any threads have been waiting to acquire longer than the current thread.
   * @return `true` if there is a queued thread preceding the current thread, and `false` if the current thread is at the head of the queue or the queue is empty
   */
  public boolean hasQueuedPredecessors();

  /**
   * Returns an estimate of the number of threads waiting to acquire.
   * @return the estimated number of threads waiting to acquire
   */
  public int getQueueLength();

  /**
   * Returns a collection containing threads that may be waiting to acquire.
   * @return the collection of threads
   */
  public Collection<Thread> getQueuedThreads();

  /**
   * Returns a collection containing threads that may be waiting to acquire in exclusive mode.
   * @return the collection of threads
   */
  public Collection<Thread> getExclusiveQueuedThreads();

  /**
   * Returns a collection containing threads that may be waiting to acquire in shared mode.
   * @return the collection of threads
   */
  public Collection<Thread> getSharedQueuedThreads();

  /**
   * Returns a string identifying this synchronizer, as well as its state.
   * @return a string identifying this synchronizer, as well as its state
   */
  public String toString();

  /**
   * Queries whether the given ConditionObject uses this synchronizer as its lock.
   * @param condition the condition
   * @return `true` if owned
   * @throws NullPointerException if the condition is null
   */
  public boolean owns(ConditionObject condition);

  /**
   * Queries whether any threads are waiting on the given condition associated with this synchronizer.
   * @param condition the condition
   * @return `true` if there are any waiting threads
   * @throws IllegalMonitorStateException if exclusive synchronization is not held
   * @throws IllegalArgumentException if the given condition is not associated with this synchronizer
   * @throws NullPointerException if the condition is null
   */
  public boolean hasWaiters(ConditionObject condition);

  /**
   * Returns an estimate of the number of threads waiting on the given condition associated with this synchronizer.
   * @param condition the condition
   * @return the estimated number of waiting threads
   * @throws IllegalMonitorStateException if exclusive synchronization is not held
   * @throws IllegalArgumentException if the given condition is not associated with this synchronizer
   * @throws NullPointerException if the condition is null
   */
  public int getWaitQueueLength(ConditionObject condition);

  /**
   * Returns a collection containing those threads that may be waiting on the given condition associated with this synchronizer.
   * @param condition the condition
   * @return the collection of threads
   * @throws IllegalMonitorStateException if exclusive synchronization is not held
   * @throws IllegalArgumentException if the given condition is not associated with this synchronizer
   * @throws NullPointerException if the condition is null
   */
  public Collection<Thread> getWaitingThreads(ConditionObject condition);
}
