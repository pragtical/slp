import java.security.NoSuchAlgorithmException;

/**
 * This exception is thrown when a particular cryptographic algorithm is requested but is not available in the environment.
 */
public class NoSuchAlgorithmException extends GeneralSecurityException {

  /**
   * Constructs a `NoSuchAlgorithmException` with no detail message.
   */
  public NoSuchAlgorithmException();

  /**
   * Constructs a `NoSuchAlgorithmException` with the specified detail message.
   * @param msg the detail message.
   */
  public NoSuchAlgorithmException(String msg);

  /**
   * Creates a `NoSuchAlgorithmException` with the specified detail message and cause.
   * @param message the detail message (which is saved for later retrieval by the `#getMessage()` method).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public NoSuchAlgorithmException(String message, Throwable cause);

  /**
   * Creates a `NoSuchAlgorithmException` with the specified cause and a detail message of `(cause==null ? null : cause.toString())` (which typically contains the class and detail message of `cause`).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public NoSuchAlgorithmException(Throwable cause);
}
