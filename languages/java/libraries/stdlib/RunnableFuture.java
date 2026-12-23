import java.util.concurrent.RunnableFuture;

/**
 * A `Future` that is `Runnable`.
 */
public interface RunnableFuture extends Runnable, Future {

  /**
   * Sets this Future to the result of its computation unless it has been cancelled (or has already been invoked, in which case effects are undefined).
   */
  public void run();
}
