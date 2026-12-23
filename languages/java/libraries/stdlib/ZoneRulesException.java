import java.time.zone.ZoneRulesException;

/**
 * Thrown to indicate a problem with time-zone configuration.
 */
public class ZoneRulesException extends DateTimeException {

  /**
   * Constructs a new date-time exception with the specified message.
   * @param message the message to use for this exception, may be null
   */
  public ZoneRulesException(String message);

  /**
   * Constructs a new date-time exception with the specified message and cause.
   * @param message the message to use for this exception, may be null
   * @param cause the cause of the exception, may be null
   */
  public ZoneRulesException(String message, Throwable cause);
}
