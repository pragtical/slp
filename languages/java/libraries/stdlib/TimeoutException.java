import java.util.concurrent.TimeoutException;

/**
 * Exception thrown when a blocking operation times out.
 */
public class TimeoutException extends Exception {

  /**
   * Constructs a `TimeoutException` with no specified detail message.
   */
  public TimeoutException();

  /**
   * Constructs a `TimeoutException` with the specified detail message.
   * @param message the detail message
   */
  public TimeoutException(String message);
}
