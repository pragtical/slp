import java.util.concurrent.ExecutorService;

/**
 * An `Executor` that provides methods to manage termination and methods that can produce a `Future` for tracking progress of one or more asynchronous tasks.
 */
public interface ExecutorService extends Executor, AutoCloseable {

  /**
   * Initiates an orderly shutdown in which previously submitted tasks are executed, but no new tasks will be accepted.
   */
  public void shutdown();

  /**
   * Attempts to stop all actively executing tasks, halts the processing of waiting tasks, and returns a list of the tasks that were awaiting execution.
   * @return list of tasks that never commenced execution
   */
  public List<Runnable> shutdownNow();

  /**
   * Returns `true` if this executor has been shut down.
   * @return `true` if this executor has been shut down
   */
  public boolean isShutdown();

  /**
   * Returns `true` if all tasks have completed following shut down.
   * @return `true` if all tasks have completed following shut down
   */
  public boolean isTerminated();

  /**
   * Blocks until all tasks have completed execution after a shutdown request, or the timeout occurs, or the current thread is interrupted, whichever happens first.
   * @param timeout the maximum time to wait
   * @param unit the time unit of the timeout argument
   * @return `true` if this executor terminated and `false` if the timeout elapsed before termination
   * @throws InterruptedException if interrupted while waiting
   */
  public boolean awaitTermination(long timeout, TimeUnit unit);

  /**
   * Submits a value-returning task for execution and returns a Future representing the pending results of the task.
   * @param task the task to submit
   * @return a Future representing pending completion of the task
   * @throws RejectedExecutionException if the task cannot be scheduled for execution
   * @throws NullPointerException if the task is null
   */
  public Future<T> submit(Callable<T> task);

  /**
   * Submits a Runnable task for execution and returns a Future representing that task.
   * @param task the task to submit
   * @param result the result to return
   * @return a Future representing pending completion of the task
   * @throws RejectedExecutionException if the task cannot be scheduled for execution
   * @throws NullPointerException if the task is null
   */
  public Future<T> submit(Runnable task, T result);

  /**
   * Submits a Runnable task for execution and returns a Future representing that task.
   * @param task the task to submit
   * @return a Future representing pending completion of the task
   * @throws RejectedExecutionException if the task cannot be scheduled for execution
   * @throws NullPointerException if the task is null
   */
  public Future<?> submit(Runnable task);

  /**
   * Executes the given tasks, returning a list of Futures holding their status and results when all complete.
   * @param tasks the collection of tasks
   * @return a list of Futures representing the tasks, in the same sequential order as produced by the iterator for the given task list, each of which has completed
   * @throws InterruptedException if interrupted while waiting, in which case unfinished tasks are cancelled
   * @throws NullPointerException if tasks or any of its elements are `null`
   * @throws RejectedExecutionException if any task cannot be scheduled for execution
   */
  public List<Future<T>> invokeAll(Collection<? extends Callable<T>> tasks);

  /**
   * Executes the given tasks, returning a list of Futures holding their status and results when all complete or the timeout expires, whichever happens first.
   * @param tasks the collection of tasks
   * @param timeout the maximum time to wait
   * @param unit the time unit of the timeout argument
   * @throws InterruptedException if interrupted while waiting, in which case unfinished tasks are cancelled
   * @throws NullPointerException if tasks, any of its elements, or unit are `null`
   * @throws RejectedExecutionException if any task cannot be scheduled for execution
   */
  public List<Future<T>> invokeAll(Collection<? extends Callable<T>> tasks, long timeout, TimeUnit unit);

  /**
   * Executes the given tasks, returning the result of one that has completed successfully (i.e., without throwing an exception), if any do.
   * @param tasks the collection of tasks
   * @return the result returned by one of the tasks
   * @throws InterruptedException if interrupted while waiting
   * @throws NullPointerException if tasks or any element task subject to execution is `null`
   * @throws IllegalArgumentException if tasks is empty
   * @throws ExecutionException if no task successfully completes
   * @throws RejectedExecutionException if tasks cannot be scheduled for execution
   */
  public T invokeAny(Collection<? extends Callable<T>> tasks);

  /**
   * Executes the given tasks, returning the result of one that has completed successfully (i.e., without throwing an exception), if any do before the given timeout elapses.
   * @param tasks the collection of tasks
   * @param timeout the maximum time to wait
   * @param unit the time unit of the timeout argument
   * @return the result returned by one of the tasks
   * @throws InterruptedException if interrupted while waiting
   * @throws NullPointerException if tasks, or unit, or any element task subject to execution is `null`
   * @throws TimeoutException if the given timeout elapses before any task successfully completes
   * @throws ExecutionException if no task successfully completes
   * @throws RejectedExecutionException if tasks cannot be scheduled for execution
   */
  public T invokeAny(Collection<? extends Callable<T>> tasks, long timeout, TimeUnit unit);

  /**
   * Initiates an orderly shutdown in which previously submitted tasks are executed, but no new tasks will be accepted.
   */
  public void close();
}
