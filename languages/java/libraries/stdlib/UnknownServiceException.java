import java.net.UnknownServiceException;

/**
 * Thrown to indicate that an unknown service exception has occurred.
 */
public class UnknownServiceException extends IOException {

  /**
   * Constructs a new `UnknownServiceException` with no detail message.
   */
  public UnknownServiceException();

  /**
   * Constructs a new `UnknownServiceException` with the specified detail message.
   * @param msg the detail message.
   */
  public UnknownServiceException(String msg);
}
