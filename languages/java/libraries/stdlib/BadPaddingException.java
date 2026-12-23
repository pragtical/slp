import javax.crypto.BadPaddingException;

/**
 * This exception is thrown when a particular padding mechanism is expected for the input data but the data is not padded properly.
 */
public class BadPaddingException extends GeneralSecurityException {

  /**
   * Constructs a `BadPaddingException` with no detail message.
   */
  public BadPaddingException();

  /**
   * Constructs a `BadPaddingException` with the specified detail message.
   * @param msg the detail message.
   */
  public BadPaddingException(String msg);
}
