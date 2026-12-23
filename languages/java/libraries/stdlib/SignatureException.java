import java.security.SignatureException;

/**
 * This is the generic Signature exception.
 */
public class SignatureException extends GeneralSecurityException {

  /**
   * Constructs a `SignatureException` with no detail message.
   */
  public SignatureException();

  /**
   * Constructs a `SignatureException` with the specified detail message.
   * @param msg the detail message.
   */
  public SignatureException(String msg);

  /**
   * Creates a `SignatureException` with the specified detail message and cause.
   * @param message the detail message (which is saved for later retrieval by the `#getMessage()` method).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public SignatureException(String message, Throwable cause);

  /**
   * Creates a `SignatureException` with the specified cause and a detail message of `(cause==null ? null : cause.toString())` (which typically contains the class and detail message of `cause`).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public SignatureException(Throwable cause);
}
