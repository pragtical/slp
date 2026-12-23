import javax.net.ssl.SSLHandshakeException;

/**
 * Indicates that the client and server could not negotiate the desired level of security.
 */
public class SSLHandshakeException extends SSLException {

  /**
   * Constructs an exception reporting an error found by an SSL subsystem during handshaking.
   * @param reason describes the problem.
   */
  public SSLHandshakeException(String reason);

  /**
   * Creates a `SSLHandshakeException` with the specified detail message and cause.
   * @param message the detail message (which is saved for later retrieval by the `#getMessage()` method).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public SSLHandshakeException(String message, Throwable cause);
}
