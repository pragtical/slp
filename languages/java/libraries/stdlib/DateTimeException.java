import java.time.DateTimeException;

/**
 * Exception used to indicate a problem while calculating a date-time.
 */
public class DateTimeException extends RuntimeException {

  /**
   * Constructs a new date-time exception with the specified message.
   * @param message the message to use for this exception, may be null
   */
  public DateTimeException(String message);

  /**
   * Constructs a new date-time exception with the specified message and cause.
   * @param message the message to use for this exception, may be null
   * @param cause the cause of the exception, may be null
   */
  public DateTimeException(String message, Throwable cause);
}
