import javax.net.ssl.SSLKeyException;

/**
 * Reports a bad SSL key.
 */
public class SSLKeyException extends SSLException {

  /**
   * Constructs an exception reporting a key management error found by an SSL subsystem.
   * @param reason describes the problem.
   */
  public SSLKeyException(String reason);

  /**
   * Creates a `SSLKeyException` with the specified detail message and cause.
   * @param message the detail message (which is saved for later retrieval by the `#getMessage()` method).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public SSLKeyException(String message, Throwable cause);
}
