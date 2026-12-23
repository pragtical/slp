import java.util.concurrent.ScheduledExecutorService;

/**
 * An `ExecutorService` that can schedule commands to run after a given delay, or to execute periodically.
 */
public interface ScheduledExecutorService extends ExecutorService {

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
   * @param command the task to execute
   * @param initialDelay the time to delay first execution
   * @param period the period between successive executions
   * @param unit the time unit of the initialDelay and period parameters
   * @return a ScheduledFuture representing pending completion of the series of repeated tasks. The future's `get()` method will never return normally, and will throw an exception upon task cancellation or abnormal termination of a task execution.
   * @throws RejectedExecutionException if the task cannot be scheduled for execution
   * @throws NullPointerException if command or unit is null
   * @throws IllegalArgumentException if period less than or equal to zero
   */
  public ScheduledFuture<?> scheduleAtFixedRate(Runnable command, long initialDelay, long period, TimeUnit unit);

  /**
   * Submits a periodic action that becomes enabled for execution first after the given initial delay, and subsequently with the given delay between the termination of one execution and the commencement of the next.
   * @param command the task to execute
   * @param initialDelay the time to delay first execution
   * @param delay the delay between the termination of one execution and the commencement of the next
   * @param unit the time unit of the initialDelay and delay parameters
   * @return a ScheduledFuture representing pending completion of the series of repeated tasks. The future's `get()` method will never return normally, and will throw an exception upon task cancellation or abnormal termination of a task execution.
   * @throws RejectedExecutionException if the task cannot be scheduled for execution
   * @throws NullPointerException if command or unit is null
   * @throws IllegalArgumentException if delay less than or equal to zero
   */
  public ScheduledFuture<?> scheduleWithFixedDelay(Runnable command, long initialDelay, long delay, TimeUnit unit);
}
