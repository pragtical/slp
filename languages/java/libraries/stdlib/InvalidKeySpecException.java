import java.security.spec.InvalidKeySpecException;

/**
 * This is the exception for invalid key specifications.
 */
public class InvalidKeySpecException extends GeneralSecurityException {

  /**
   * Constructs an InvalidKeySpecException with no detail message.
   */
  public InvalidKeySpecException();

  /**
   * Constructs an InvalidKeySpecException with the specified detail message.
   * @param msg the detail message.
   */
  public InvalidKeySpecException(String msg);

  /**
   * Creates an `InvalidKeySpecException` with the specified detail message and cause.
   * @param message the detail message (which is saved for later retrieval by the `#getMessage()` method).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public InvalidKeySpecException(String message, Throwable cause);

  /**
   * Creates an `InvalidKeySpecException` with the specified cause and a detail message of `(cause==null ? null : cause.toString())` (which typically contains the class and detail message of `cause`).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public InvalidKeySpecException(Throwable cause);
}
