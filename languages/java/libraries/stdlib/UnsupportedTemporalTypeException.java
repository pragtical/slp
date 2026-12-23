import java.time.temporal.UnsupportedTemporalTypeException;

/**
 * UnsupportedTemporalTypeException indicates that a ChronoField or ChronoUnit is not supported for a Temporal class.
 */
public class UnsupportedTemporalTypeException extends DateTimeException {

  /**
   * Constructs a new UnsupportedTemporalTypeException with the specified message.
   * @param message the message to use for this exception, may be null
   */
  public UnsupportedTemporalTypeException(String message);

  /**
   * Constructs a new UnsupportedTemporalTypeException with the specified message and cause.
   * @param message the message to use for this exception, may be null
   * @param cause the cause of the exception, may be null
   */
  public UnsupportedTemporalTypeException(String message, Throwable cause);
}
