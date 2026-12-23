import java.util.concurrent.Executor;

/**
 * An object that executes submitted `Runnable` tasks.
 */
public interface Executor {

  /**
   * Executes the given command at some time in the future.
   * @param command the runnable task
   * @throws RejectedExecutionException if this task cannot be accepted for execution
   * @throws NullPointerException if command is null
   */
  public void execute(Runnable command);
}
