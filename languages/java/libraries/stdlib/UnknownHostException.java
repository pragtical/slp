import java.net.UnknownHostException;

/**
 * Thrown to indicate that the IP address of a host could not be determined.
 */
public class UnknownHostException extends IOException {

  /**
   * Constructs a new `UnknownHostException` with the specified detail message.
   * @param message the detail message.
   */
  public UnknownHostException(String message);

  /**
   * Constructs a new `UnknownHostException` with no detail message.
   */
  public UnknownHostException();
}
