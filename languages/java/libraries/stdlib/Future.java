import java.util.concurrent.Future;

/**
 * A `Future` represents the result of an asynchronous computation.
 */
public interface Future {

  /**
   * Attempts to cancel execution of this task.
   * @param mayInterruptIfRunning `true` if the thread executing this task should be interrupted (if the thread is known to the implementation); otherwise, in-progress tasks are allowed to complete
   * @return `false` if the task could not be cancelled, typically because it has already completed; `true` otherwise. If two or more threads cause a task to be cancelled, then at least one of them returns `true`. Implementations may provide stronger guarantees.
   */
  public boolean cancel(boolean mayInterruptIfRunning);

  /**
   * Returns `true` if this task was cancelled before it completed normally.
   * @return `true` if this task was cancelled before it completed
   */
  public boolean isCancelled();

  /**
   * Returns `true` if this task completed.
   * @return `true` if this task completed
   */
  public boolean isDone();

  /**
   * Waits if necessary for the computation to complete, and then retrieves its result.
   * @return the computed result
   * @throws CancellationException if the computation was cancelled
   * @throws ExecutionException if the computation threw an exception
   * @throws InterruptedException if the current thread was interrupted while waiting
   */
  public V get();

  /**
   * Waits if necessary for at most the given time for the computation to complete, and then retrieves its result, if available.
   * @param timeout the maximum time to wait
   * @param unit the time unit of the timeout argument
   * @return the computed result
   * @throws CancellationException if the computation was cancelled
   * @throws ExecutionException if the computation threw an exception
   * @throws InterruptedException if the current thread was interrupted while waiting
   * @throws TimeoutException if the wait timed out
   */
  public V get(long timeout, TimeUnit unit);

  /**
   * Returns the computed result, without waiting.
   * @return the computed result
   * @throws IllegalStateException if the task has not completed or the task did not complete with a result
   */
  public V resultNow();

  /**
   * Returns the exception thrown by the task, without waiting.
   * @return the exception thrown by the task
   * @throws IllegalStateException if the task has not completed, the task completed normally, or the task was cancelled
   */
  public Throwable exceptionNow();

  /**
   * Returns the computation state.
   */
  public State state();
}
