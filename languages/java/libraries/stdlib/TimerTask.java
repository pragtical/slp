import java.util.TimerTask;

/**
 * A task that can be scheduled for one-time or repeated execution by a `Timer`.
 */
public class TimerTask extends Runnable {

  /**
   * The action to be performed by this timer task.
   */
  public void run();

  /**
   * Cancels this timer task.
   */
  public boolean cancel();

  /**
   * Returns the scheduled execution time of the most recent actual execution of this task.
   * @return the time at which the most recent execution of this task was scheduled to occur, in the format returned by Date.getTime(). The return value is undefined if the task has yet to commence its first execution.
   */
  public long scheduledExecutionTime();
}
