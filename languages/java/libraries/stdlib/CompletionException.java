import java.util.concurrent.CompletionException;

/**
 * Exception thrown when an error or other exception is encountered in the course of completing a result or task.
 */
public class CompletionException extends RuntimeException {

  /**
   * Constructs a `CompletionException` with the specified detail message and cause.
   * @param message the detail message
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method)
   */
  public CompletionException(String message, Throwable cause);

  /**
   * Constructs a `CompletionException` with the specified cause.
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method)
   */
  public CompletionException(Throwable cause);
}
