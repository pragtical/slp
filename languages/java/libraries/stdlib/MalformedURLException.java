import java.net.MalformedURLException;

/**
 * Thrown to indicate that a malformed URL has occurred.
 */
public class MalformedURLException extends IOException {

  /**
   * Constructs a `MalformedURLException` with no detail message.
   */
  public MalformedURLException();

  /**
   * Constructs a `MalformedURLException` with the specified detail message.
   * @param msg the detail message.
   */
  public MalformedURLException(String msg);
}
