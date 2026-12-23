import java.io.InvalidObjectException;

/**
 * Indicates that one or more deserialized objects failed validation tests.
 */
public class InvalidObjectException extends ObjectStreamException {

  /**
   * Constructs an `InvalidObjectException`.
   * @param reason Detailed message explaining the reason for the failure.
   */
  public InvalidObjectException(String reason);

  /**
   * Constructs an `InvalidObjectException` with the given reason and cause.
   * @param reason Detailed message explaining the reason for the failure.
   * @param cause the cause
   */
  public InvalidObjectException(String reason, Throwable cause);
}
