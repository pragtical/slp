import java.util.concurrent.CancellationException;

/**
 * Exception indicating that the result of a value-producing task, such as a `FutureTask`, cannot be retrieved because the task was cancelled.
 */
public class CancellationException extends IllegalStateException {

  /**
   * Constructs a `CancellationException` with no detail message.
   */
  public CancellationException();

  /**
   * Constructs a `CancellationException` with the specified detail message.
   * @param message the detail message
   */
  public CancellationException(String message);
}
