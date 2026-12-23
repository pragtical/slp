import javax.net.ssl.SSLProtocolException;

/**
 * Reports an error in the operation of the SSL protocol.
 */
public class SSLProtocolException extends SSLException {

  /**
   * Constructs an exception reporting an SSL protocol error detected by an SSL subsystem.
   * @param reason describes the problem.
   */
  public SSLProtocolException(String reason);

  /**
   * Creates a `SSLProtocolException` with the specified detail message and cause.
   * @param message the detail message (which is saved for later retrieval by the `#getMessage()` method).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public SSLProtocolException(String message, Throwable cause);
}
