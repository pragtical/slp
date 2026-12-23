import java.util.concurrent.RunnableScheduledFuture;

/**
 * A `ScheduledFuture` that is `Runnable`.
 */
public interface RunnableScheduledFuture extends RunnableFuture, ScheduledFuture {

  /**
   * Returns `true` if this task is periodic.
   * @return `true` if this task is periodic
   */
  public boolean isPeriodic();
}
