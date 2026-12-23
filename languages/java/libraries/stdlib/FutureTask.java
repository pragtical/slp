import java.util.concurrent.FutureTask;

/**
 * A cancellable asynchronous computation.
 */
public class FutureTask extends RunnableFuture {

  /**
   * Creates a `FutureTask` that will, upon running, execute the given `Callable`.
   * @param callable the callable task
   * @throws NullPointerException if the callable is null
   */
  public FutureTask(Callable<V> callable);

  /**
   * Creates a `FutureTask` that will, upon running, execute the given `Runnable`, and arrange that `get` will return the given result on successful completion.
   * @param runnable the runnable task
   * @param result the result to return on successful completion. If you don't need a particular result, consider using constructions of the form: `Future<?> f = new FutureTask<Void>(runnable, null)`
   * @throws NullPointerException if the runnable is null
   */
  public FutureTask(Runnable runnable, V result);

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
   * Attempts to cancel execution of this task.
   * @param mayInterruptIfRunning `true` if the thread executing this task should be interrupted (if the thread is known to the implementation); otherwise, in-progress tasks are allowed to complete
   * @return `false` if the task could not be cancelled, typically because it has already completed; `true` otherwise. If two or more threads cause a task to be cancelled, then at least one of them returns `true`. Implementations may provide stronger guarantees.
   */
  public boolean cancel(boolean mayInterruptIfRunning);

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

  /**
   * Sets this Future to the result of its computation unless it has been cancelled (or has already been invoked, in which case effects are undefined).
   */
  public void run();

  /**
   * Returns a string representation of this FutureTask.
   * @return a string representation of this FutureTask
   */
  public String toString();
}
