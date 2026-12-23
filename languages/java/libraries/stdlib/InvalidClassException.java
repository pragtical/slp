import java.io.InvalidClassException;

/**
 * Thrown when the Serialization runtime detects one of the following problems with a Class.
 */
public class InvalidClassException extends ObjectStreamException {

  /**
   * Name of the invalid class.
   */
  public String classname;

  /**
   * Report an InvalidClassException for the reason specified.
   * @param reason String describing the reason for the exception.
   */
  public InvalidClassException(String reason);

  /**
   * Constructs an InvalidClassException object.
   * @param cname a String naming the invalid class.
   * @param reason a String describing the reason for the exception.
   */
  public InvalidClassException(String cname, String reason);

  /**
   * Report an InvalidClassException for the reason and cause specified.
   * @param reason String describing the reason for the exception.
   * @param cause the cause
   */
  public InvalidClassException(String reason, Throwable cause);

  /**
   * Report an InvalidClassException for the reason and cause specified.
   * @param cname a String naming the invalid class.
   * @param reason String describing the reason for the exception.
   * @param cause the cause
   */
  public InvalidClassException(String cname, String reason, Throwable cause);

  /**
   * Produce the message and include the classname, if present.
   */
  public String getMessage();
}
