import java.util.concurrent.ForkJoinWorkerThread;

/**
 * A thread managed by a `ForkJoinPool`, which executes `ForkJoinTask`s.
 */
public class ForkJoinWorkerThread extends Thread {

  /**
   * Returns the pool hosting this thread.
   * @return the pool
   */
  public ForkJoinPool getPool();

  /**
   * Returns the unique index number of this thread in its pool.
   * @return the index number
   */
  public int getPoolIndex();

  /**
   * {@return a (non-negative) estimate of the number of tasks in the thread's queue}
   */
  public int getQueuedTaskCount();

  /**
   * This method is required to be public, but should never be called explicitly.
   */
  public void run();
}
