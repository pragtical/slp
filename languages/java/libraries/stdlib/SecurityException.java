/**
 * Thrown to indicate a security violation.
 */
public class SecurityException extends RuntimeException {

  /**
   * Constructs a `SecurityException` with no detail message.
   */
  public SecurityException();

  /**
   * Constructs a `SecurityException` with the specified detail message.
   * @param s the detail message.
   */
  public SecurityException(String s);

  /**
   * Creates a `SecurityException` with the specified detail message and cause.
   * @param message the detail message (which is saved for later retrieval by the `#getMessage()` method).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public SecurityException(String message, Throwable cause);

  /**
   * Creates a `SecurityException` with the specified cause and a detail message of `(cause==null ? null : cause.toString())` (which typically contains the class and detail message of `cause`).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public SecurityException(Throwable cause);
}
