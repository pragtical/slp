import javax.net.ssl.SSLException;

/**
 * Indicates some kind of error detected by an SSL subsystem.
 */
public class SSLException extends IOException {

  /**
   * Constructs an exception reporting an error found by an SSL subsystem.
   * @param reason describes the problem.
   */
  public SSLException(String reason);

  /**
   * Creates a `SSLException` with the specified detail message and cause.
   * @param message the detail message (which is saved for later retrieval by the `#getMessage()` method).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public SSLException(String message, Throwable cause);

  /**
   * Creates a `SSLException` with the specified cause and a detail message of `(cause==null ? null : cause.toString())` (which typically contains the class and detail message of `cause`).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public SSLException(Throwable cause);
}
