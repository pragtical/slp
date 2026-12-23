import javax.crypto.AEADBadTagException;

/**
 * This exception is thrown when a `Cipher` operating in an AEAD mode (such as GCM/CCM) is unable to verify the supplied authentication tag.
 */
public class AEADBadTagException extends BadPaddingException {

  /**
   * Constructs an `AEADBadTagException` with no detail message.
   */
  public AEADBadTagException();

  /**
   * Constructs an `AEADBadTagException` with the specified detail message.
   * @param msg the detail message.
   */
  public AEADBadTagException(String msg);
}
