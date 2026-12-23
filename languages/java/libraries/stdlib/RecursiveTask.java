import java.util.concurrent.RecursiveTask;

/**
 * A recursive result-bearing `ForkJoinTask`.
 */
public class RecursiveTask extends ForkJoinTask {

  /**
   * Returns the result that would be returned by `#join`, even if this task completed abnormally, or `null` if this task is not known to have been completed.
   * @return the result, or `null` if not completed
   */
  public V getRawResult();
}
