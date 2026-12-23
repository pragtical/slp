import java.util.concurrent.ExecutionException;

/**
 * Exception thrown when attempting to retrieve the result of a task that aborted by throwing an exception.
 */
public class ExecutionException extends Exception {

  /**
   * Constructs an `ExecutionException` with the specified detail message and cause.
   * @param message the detail message
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method)
   */
  public ExecutionException(String message, Throwable cause);

  /**
   * Constructs an `ExecutionException` with the specified cause.
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method)
   */
  public ExecutionException(Throwable cause);
}
