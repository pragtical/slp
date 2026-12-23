import javax.crypto.ShortBufferException;

/**
 * This exception is thrown when an output buffer provided by the user is too short to hold the operation result.
 */
public class ShortBufferException extends GeneralSecurityException {

  /**
   * Constructs a `ShortBufferException` with no detail message.
   */
  public ShortBufferException();

  /**
   * Constructs a `ShortBufferException` with the specified detail message.
   * @param msg the detail message.
   */
  public ShortBufferException(String msg);
}
