import java.io.NotActiveException;

/**
 * Thrown when serialization or deserialization is not active.
 */
public class NotActiveException extends ObjectStreamException {

  /**
   * Constructor to create a new NotActiveException with the reason given.
   * @param reason a String describing the reason for the exception.
   */
  public NotActiveException(String reason);

  /**
   * Constructor to create a new NotActiveException without a reason.
   */
  public NotActiveException();
}
