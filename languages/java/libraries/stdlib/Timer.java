import java.util.Timer;

/**
 * A facility for threads to schedule tasks for future execution in a background thread.
 */
public class Timer {

  /**
   * Creates a new timer.
   */
  public Timer();

  /**
   * Creates a new timer whose associated thread may be specified to `run as a daemon`.
   * @param isDaemon true if the associated thread should run as a daemon.
   */
  public Timer(boolean isDaemon);

  /**
   * Creates a new timer whose associated thread has the specified name.
   * @param name the name of the associated thread
   * @throws NullPointerException if `name` is null
   */
  public Timer(String name);

  /**
   * Creates a new timer whose associated thread has the specified name, and may be specified to `run as a daemon`.
   * @param name the name of the associated thread
   * @param isDaemon true if the associated thread should run as a daemon
   * @throws NullPointerException if `name` is null
   */
  public Timer(String name, boolean isDaemon);

  /**
   * Schedules the specified task for execution after the specified delay.
   * @param task task to be scheduled.
   * @param delay delay in milliseconds before task is to be executed.
   * @throws IllegalArgumentException if `delay` is negative, or `delay + System.currentTimeMillis()` is negative.
   * @throws IllegalStateException if task was already scheduled or cancelled, timer was cancelled, or timer thread terminated.
   * @throws NullPointerException if `task` is null
   */
  public void schedule(TimerTask task, long delay);

  /**
   * Schedules the specified task for execution at the specified time.
   * @param task task to be scheduled.
   * @param time time at which task is to be executed.
   * @throws IllegalArgumentException if `time.getTime()` is negative.
   * @throws IllegalStateException if task was already scheduled or cancelled, timer was cancelled, or timer thread terminated.
   * @throws NullPointerException if `task` or `time` is null
   */
  public void schedule(TimerTask task, Date time);

  /**
   * Schedules the specified task for repeated fixed-delay execution, beginning after the specified delay.
   * @param task task to be scheduled.
   * @param delay delay in milliseconds before task is to be executed.
   * @param period time in milliseconds between successive task executions.
   * @throws IllegalArgumentException if `delay < 0`, or `delay + System.currentTimeMillis() < 0`, or `period <= 0`
   * @throws IllegalStateException if task was already scheduled or cancelled, timer was cancelled, or timer thread terminated.
   * @throws NullPointerException if `task` is null
   */
  public void schedule(TimerTask task, long delay, long period);

  /**
   * Schedules the specified task for repeated fixed-delay execution, beginning at the specified time.
   * @param task task to be scheduled.
   * @param firstTime First time at which task is to be executed.
   * @param period time in milliseconds between successive task executions.
   * @throws IllegalArgumentException if `firstTime.getTime() < 0`, or `period <= 0`
   * @throws IllegalStateException if task was already scheduled or cancelled, timer was cancelled, or timer thread terminated.
   * @throws NullPointerException if `task` or `firstTime` is null
   */
  public void schedule(TimerTask task, Date firstTime, long period);

  /**
   * Schedules the specified task for repeated fixed-rate execution, beginning after the specified delay.
   * @param task task to be scheduled.
   * @param delay delay in milliseconds before task is to be executed.
   * @param period time in milliseconds between successive task executions.
   * @throws IllegalArgumentException if `delay < 0`, or `delay + System.currentTimeMillis() < 0`, or `period <= 0`
   * @throws IllegalStateException if task was already scheduled or cancelled, timer was cancelled, or timer thread terminated.
   * @throws NullPointerException if `task` is null
   */
  public void scheduleAtFixedRate(TimerTask task, long delay, long period);

  /**
   * Schedules the specified task for repeated fixed-rate execution, beginning at the specified time.
   * @param task task to be scheduled.
   * @param firstTime First time at which task is to be executed.
   * @param period time in milliseconds between successive task executions.
   * @throws IllegalArgumentException if `firstTime.getTime() < 0` or `period <= 0`
   * @throws IllegalStateException if task was already scheduled or cancelled, timer was cancelled, or timer thread terminated.
   * @throws NullPointerException if `task` or `firstTime` is null
   */
  public void scheduleAtFixedRate(TimerTask task, Date firstTime, long period);

  /**
   * Terminates this timer, discarding any currently scheduled tasks.
   */
  public void cancel();

  /**
   * Removes all cancelled tasks from this timer's task queue.
   * @return the number of tasks removed from the queue.
   */
  public int purge();
}
