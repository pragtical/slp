import java.security.KeyException;

/**
 * This is the basic key exception.
 */
public class KeyException extends GeneralSecurityException {

  /**
   * Constructs a `KeyException` with no detail message.
   */
  public KeyException();

  /**
   * Constructs a `KeyException` with the specified detail message.
   * @param msg the detail message.
   */
  public KeyException(String msg);

  /**
   * Creates a `KeyException` with the specified detail message and cause.
   * @param message the detail message (which is saved for later retrieval by the `#getMessage()` method).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public KeyException(String message, Throwable cause);

  /**
   * Creates a `KeyException` with the specified cause and a detail message of `(cause==null ? null : cause.toString())` (which typically contains the class and detail message of `cause`).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public KeyException(Throwable cause);
}
