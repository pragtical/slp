import java.security.KeyManagementException;

/**
 * This is the general key management exception for all operations dealing with key management.
 */
public class KeyManagementException extends KeyException {

  /**
   * Constructs a `KeyManagementException` with no detail message.
   */
  public KeyManagementException();

  /**
   * Constructs a `KeyManagementException` with the specified detail message.
   * @param msg the detail message.
   */
  public KeyManagementException(String msg);

  /**
   * Creates a `KeyManagementException` with the specified detail message and cause.
   * @param message the detail message (which is saved for later retrieval by the `#getMessage()` method).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public KeyManagementException(String message, Throwable cause);

  /**
   * Creates a `KeyManagementException` with the specified cause and a detail message of `(cause==null ? null : cause.toString())` (which typically contains the class and detail message of `cause`).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public KeyManagementException(Throwable cause);
}
