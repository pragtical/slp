import java.util.concurrent.RejectedExecutionException;

/**
 * Exception thrown by an `Executor` when a task cannot be accepted for execution.
 */
public class RejectedExecutionException extends RuntimeException {

  /**
   * Constructs a `RejectedExecutionException` with no detail message.
   */
  public RejectedExecutionException();

  /**
   * Constructs a `RejectedExecutionException` with the specified detail message.
   * @param message the detail message
   */
  public RejectedExecutionException(String message);

  /**
   * Constructs a `RejectedExecutionException` with the specified detail message and cause.
   * @param message the detail message
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method)
   */
  public RejectedExecutionException(String message, Throwable cause);

  /**
   * Constructs a `RejectedExecutionException` with the specified cause.
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method)
   */
  public RejectedExecutionException(Throwable cause);
}
