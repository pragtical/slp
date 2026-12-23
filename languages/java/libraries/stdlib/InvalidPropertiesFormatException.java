import java.util.InvalidPropertiesFormatException;

/**
 * Thrown to indicate that an operation could not complete because the input did not conform to the appropriate XML document type for a collection of properties, as per the `Properties` specification.
 */
public class InvalidPropertiesFormatException extends IOException {

  /**
   * Constructs an InvalidPropertiesFormatException with the specified cause.
   * @param cause the cause (which is saved for later retrieval by the `Throwable#getCause()` method).
   */
  public InvalidPropertiesFormatException(Throwable cause);

  /**
   * Constructs an InvalidPropertiesFormatException with the specified detail message.
   * @param message the detail message. The detail message is saved for later retrieval by the `Throwable#getMessage()` method.
   */
  public InvalidPropertiesFormatException(String message);
}
