import javax.net.ssl.SSLPeerUnverifiedException;

/**
 * Indicates that the peer's identity has not been verified.
 */
public class SSLPeerUnverifiedException extends SSLException {

  /**
   * Constructs an exception reporting that the SSL peer's identity has not been verified.
   * @param reason describes the problem.
   */
  public SSLPeerUnverifiedException(String reason);

  /**
   * Creates a `SSLPeerUnverifiedException` with the specified detail message and cause.
   * @param message the detail message (which is saved for later retrieval by the `#getMessage()` method).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public SSLPeerUnverifiedException(String message, Throwable cause);
}
