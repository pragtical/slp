import java.util.concurrent.CyclicBarrier;

/**
 * A synchronization aid that allows a set of threads to all wait for each other to reach a common barrier point.
 */
public class CyclicBarrier {

  /**
   * Creates a new `CyclicBarrier` that will trip when the given number of parties (threads) are waiting upon it, and which will execute the given barrier action when the barrier is tripped, performed by the last thread entering the barrier.
   * @param parties the number of threads that must invoke `#await` before the barrier is tripped
   * @param barrierAction the command to execute when the barrier is tripped, or `null` if there is no action
   * @throws IllegalArgumentException if `parties` is less than 1
   */
  public CyclicBarrier(int parties, Runnable barrierAction);

  /**
   * Creates a new `CyclicBarrier` that will trip when the given number of parties (threads) are waiting upon it, and does not perform a predefined action when the barrier is tripped.
   * @param parties the number of threads that must invoke `#await` before the barrier is tripped
   * @throws IllegalArgumentException if `parties` is less than 1
   */
  public CyclicBarrier(int parties);

  /**
   * Returns the number of parties required to trip this barrier.
   * @return the number of parties required to trip this barrier
   */
  public int getParties();

  /**
   * Waits until all `parties` have invoked `await` on this barrier.
   * @return the arrival index of the current thread, where index `getParties() - 1` indicates the first to arrive and zero indicates the last to arrive
   * @throws InterruptedException if the current thread was interrupted while waiting
   * @throws BrokenBarrierException if another thread was interrupted or timed out while the current thread was waiting, or the barrier was reset, or the barrier was broken when `await` was called, or the barrier action (if present) failed due to an exception
   */
  public int await();

  /**
   * Waits until all `parties` have invoked `await` on this barrier, or the specified waiting time elapses.
   * @param timeout the time to wait for the barrier
   * @param unit the time unit of the timeout parameter
   * @return the arrival index of the current thread, where index `getParties() - 1` indicates the first to arrive and zero indicates the last to arrive
   * @throws InterruptedException if the current thread was interrupted while waiting
   * @throws TimeoutException if the specified timeout elapses. In this case the barrier will be broken.
   * @throws BrokenBarrierException if another thread was interrupted or timed out while the current thread was waiting, or the barrier was reset, or the barrier was broken when `await` was called, or the barrier action (if present) failed due to an exception
   */
  public int await(long timeout, TimeUnit unit);

  /**
   * Queries if this barrier is in a broken state.
   * @return `true` if one or more parties broke out of this barrier due to interruption or timeout since construction or the last reset, or a barrier action failed due to an exception; `false` otherwise.
   */
  public boolean isBroken();

  /**
   * Resets the barrier to its initial state.
   */
  public void reset();

  /**
   * Returns the number of parties currently waiting at the barrier.
   * @return the number of parties currently blocked in `#await`
   */
  public int getNumberWaiting();
}
