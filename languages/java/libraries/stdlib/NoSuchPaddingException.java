import javax.crypto.NoSuchPaddingException;

/**
 * This exception is thrown when a particular padding mechanism is requested but is not available in the environment.
 */
public class NoSuchPaddingException extends GeneralSecurityException {

  /**
   * Constructs a `NoSuchPaddingException` with no detail message.
   */
  public NoSuchPaddingException();

  /**
   * Constructs a `NoSuchPaddingException` with the specified detail message.
   * @param msg the detail message.
   */
  public NoSuchPaddingException(String msg);
}
