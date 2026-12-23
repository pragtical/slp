import java.security.UnrecoverableEntryException;

/**
 * This exception is thrown if an entry in the keystore cannot be recovered.
 */
public class UnrecoverableEntryException extends GeneralSecurityException {

  /**
   * Constructs an `UnrecoverableEntryException` with no detail message.
   */
  public UnrecoverableEntryException();

  /**
   * Constructs an `UnrecoverableEntryException` with the specified detail message, which provides more information about why this exception has been thrown.
   * @param msg the detail message.
   */
  public UnrecoverableEntryException(String msg);
}
