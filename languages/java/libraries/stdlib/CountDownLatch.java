import java.util.concurrent.CountDownLatch;

/**
 * A synchronization aid that allows one or more threads to wait until a set of operations being performed in other threads completes.
 */
public class CountDownLatch {

  /**
   * Constructs a `CountDownLatch` initialized with the given count.
   * @param count the number of times `#countDown` must be invoked before threads can pass through `#await`
   * @throws IllegalArgumentException if `count` is negative
   */
  public CountDownLatch(int count);

  /**
   * Causes the current thread to wait until the latch has counted down to zero, unless the thread is `interrupted`.
   * @throws InterruptedException if the current thread is interrupted while waiting
   */
  public void await();

  /**
   * Causes the current thread to wait until the latch has counted down to zero, unless the thread is `interrupted`, or the specified waiting time elapses.
   * @param timeout the maximum time to wait
   * @param unit the time unit of the `timeout` argument
   * @return `true` if the count reached zero and `false` if the waiting time elapsed before the count reached zero
   * @throws InterruptedException if the current thread is interrupted while waiting
   */
  public boolean await(long timeout, TimeUnit unit);

  /**
   * Decrements the count of the latch, releasing all waiting threads if the count reaches zero.
   */
  public void countDown();

  /**
   * Returns the current count.
   * @return the current count
   */
  public long getCount();

  /**
   * Returns a string identifying this latch, as well as its state.
   * @return a string identifying this latch, as well as its state
   */
  public String toString();
}
