import java.util.concurrent.RejectedExecutionHandler;

/**
 * A handler for tasks that cannot be executed by a `ThreadPoolExecutor`.
 */
public interface RejectedExecutionHandler {

  /**
   * Method that may be invoked by a `ThreadPoolExecutor` when `execute` cannot accept a task.
   * @param r the runnable task requested to be executed
   * @param executor the executor attempting to execute this task
   * @throws RejectedExecutionException if there is no remedy
   */
  public void rejectedExecution(Runnable r, ThreadPoolExecutor executor);
}
