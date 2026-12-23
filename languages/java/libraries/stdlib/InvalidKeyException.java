import java.security.InvalidKeyException;

/**
 * This is the exception for invalid Keys (invalid encoding, wrong length, uninitialized, etc.).
 */
public class InvalidKeyException extends KeyException {

  /**
   * Constructs an `InvalidKeyException` with no detail message.
   */
  public InvalidKeyException();

  /**
   * Constructs an `InvalidKeyException` with the specified detail message.
   * @param msg the detail message.
   */
  public InvalidKeyException(String msg);

  /**
   * Creates an `InvalidKeyException` with the specified detail message and cause.
   * @param message the detail message (which is saved for later retrieval by the `#getMessage()` method).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public InvalidKeyException(String message, Throwable cause);

  /**
   * Creates an `InvalidKeyException` with the specified cause and a detail message of `(cause==null ? null : cause.toString())` (which typically contains the class and detail message of `cause`).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public InvalidKeyException(Throwable cause);
}
