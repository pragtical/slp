import java.security.DigestException;

/**
 * This is the generic Message Digest exception.
 */
public class DigestException extends GeneralSecurityException {

  /**
   * Constructs a `DigestException` with no detail message.
   */
  public DigestException();

  /**
   * Constructs a `DigestException` with the specified detail message.
   * @param msg the detail message.
   */
  public DigestException(String msg);

  /**
   * Creates a `DigestException` with the specified detail message and cause.
   * @param message the detail message (which is saved for later retrieval by the `#getMessage()` method).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public DigestException(String message, Throwable cause);

  /**
   * Creates a `DigestException` with the specified cause and a detail message of `(cause==null ? null : cause.toString())` (which typically contains the class and detail message of `cause`).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public DigestException(Throwable cause);
}
