import java.util.concurrent.ScheduledThreadPoolExecutor;

/**
 * A `ThreadPoolExecutor` that can additionally schedule commands to run after a given delay, or to execute periodically.
 */
public class ScheduledThreadPoolExecutor extends ThreadPoolExecutor, ScheduledExecutorService {

  /**
   * Creates a new `ScheduledThreadPoolExecutor` with the given core pool size.
   * @param corePoolSize the number of threads to keep in the pool, even if they are idle, unless `allowCoreThreadTimeOut` is set
   * @throws IllegalArgumentException if `corePoolSize < 0`
   */
  public ScheduledThreadPoolExecutor(int corePoolSize);

  /**
   * Creates a new `ScheduledThreadPoolExecutor` with the given initial parameters.
   * @param corePoolSize the number of threads to keep in the pool, even if they are idle, unless `allowCoreThreadTimeOut` is set
   * @param threadFactory the factory to use when the executor creates a new thread
   * @throws IllegalArgumentException if `corePoolSize < 0`
   * @throws NullPointerException if `threadFactory` is null
   */
  public ScheduledThreadPoolExecutor(int corePoolSize, ThreadFactory threadFactory);

  /**
   * Creates a new `ScheduledThreadPoolExecutor` with the given initial parameters.
   * @param corePoolSize the number of threads to keep in the pool, even if they are idle, unless `allowCoreThreadTimeOut` is set
   * @param handler the handler to use when execution is blocked because the thread bounds and queue capacities are reached
   * @throws IllegalArgumentException if `corePoolSize < 0`
   * @throws NullPointerException if `handler` is null
   */
  public ScheduledThreadPoolExecutor(int corePoolSize, RejectedExecutionHandler handler);

  /**
   * Creates a new `ScheduledThreadPoolExecutor` with the given initial parameters.
   * @param corePoolSize the number of threads to keep in the pool, even if they are idle, unless `allowCoreThreadTimeOut` is set
   * @param threadFactory the factory to use when the executor creates a new thread
   * @param handler the handler to use when execution is blocked because the thread bounds and queue capacities are reached
   * @throws IllegalArgumentException if `corePoolSize < 0`
   * @throws NullPointerException if `threadFactory` or `handler` is null
   */
  public ScheduledThreadPoolExecutor(int corePoolSize, ThreadFactory threadFactory, RejectedExecutionHandler handler);

  /**
   * Submits a one-shot task that becomes enabled for execution after the given delay.
   * @param command the task to execute
   * @param delay the time from now to delay execution
   * @param unit the time unit of the delay parameter
   * @return a ScheduledFuture representing pending completion of the task and whose `get()` method will return `null` upon completion
   * @throws RejectedExecutionException if the task cannot be scheduled for execution
   * @throws NullPointerException if command or unit is null
   */
  public ScheduledFuture<?> schedule(Runnable command, long delay, TimeUnit unit);

  /**
   * Submits a value-returning one-shot task that becomes enabled for execution after the given delay.
   * @param callable the function to execute
   * @param delay the time from now to delay execution
   * @param unit the time unit of the delay parameter
   * @return a ScheduledFuture that can be used to extract result or cancel
   * @throws RejectedExecutionException if the task cannot be scheduled for execution
   * @throws NullPointerException if callable or unit is null
   */
  public ScheduledFuture<V> schedule(Callable<V> callable, long delay, TimeUnit unit);

  /**
   * Submits a periodic action that becomes enabled for execution first after the given initial delay, and subsequently with the given period; that is, executions will commence after `initialDelay`, then `initialDelay + period`, then `initialDelay + 2 * period`, and so on.
   */
  public ScheduledFuture<?> scheduleAtFixedRate(Runnable command, long initialDelay, long period, TimeUnit unit);

  /**
   * Submits a periodic action that becomes enabled for execution first after the given initial delay, and subsequently with the given delay between the termination of one execution and the commencement of the next.
   */
  public ScheduledFuture<?> scheduleWithFixedDelay(Runnable command, long initialDelay, long delay, TimeUnit unit);

  /**
   * Executes `command` with zero required delay.
   * @throws RejectedExecutionException at discretion of `RejectedExecutionHandler`, if the task cannot be accepted for execution because the executor has been shut down
   */
  public void execute(Runnable command);

  /**
   * Submits a Runnable task for execution and returns a Future representing that task.
   * @param task the task to submit
   * @return a Future representing pending completion of the task
   * @throws RejectedExecutionException if the task cannot be scheduled for execution
   * @throws NullPointerException if the task is null
   */
  public Future<?> submit(Runnable task);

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
   * Submits a value-returning task for execution and returns a Future representing the pending results of the task.
   * @param task the task to submit
   * @return a Future representing pending completion of the task
   * @throws RejectedExecutionException if the task cannot be scheduled for execution
   * @throws NullPointerException if the task is null
   */
  public Future<T> submit(Callable<T> task);

  /**
   * Sets the policy on whether to continue executing existing periodic tasks even when this executor has been `shutdown`.
   * @param value if `true`, continue after shutdown, else don't
   */
  public void setContinueExistingPeriodicTasksAfterShutdownPolicy(boolean value);

  /**
   * Gets the policy on whether to continue executing existing periodic tasks even when this executor has been `shutdown`.
   * @return `true` if will continue after shutdown
   */
  public boolean getContinueExistingPeriodicTasksAfterShutdownPolicy();

  /**
   * Sets the policy on whether to execute existing delayed tasks even when this executor has been `shutdown`.
   * @param value if `true`, execute after shutdown, else don't
   */
  public void setExecuteExistingDelayedTasksAfterShutdownPolicy(boolean value);

  /**
   * Gets the policy on whether to execute existing delayed tasks even when this executor has been `shutdown`.
   * @return `true` if will execute after shutdown
   */
  public boolean getExecuteExistingDelayedTasksAfterShutdownPolicy();

  /**
   * Sets the policy on whether cancelled tasks should be immediately removed from the work queue at time of cancellation.
   * @param value if `true`, remove on cancellation, else don't
   */
  public void setRemoveOnCancelPolicy(boolean value);

  /**
   * Gets the policy on whether cancelled tasks should be immediately removed from the work queue at time of cancellation.
   * @return `true` if cancelled tasks are immediately removed from the queue
   */
  public boolean getRemoveOnCancelPolicy();

  /**
   * Initiates an orderly shutdown in which previously submitted tasks are executed, but no new tasks will be accepted.
   */
  public void shutdown();

  /**
   * Attempts to stop all actively executing tasks, halts the processing of waiting tasks, and returns a list of the tasks that were awaiting execution.
   */
  public List<Runnable> shutdownNow();

  /**
   * Returns the task queue used by this executor.
   * @return the task queue
   */
  public BlockingQueue<Runnable> getQueue();
}
