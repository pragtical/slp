import java.security.KeyStoreException;

/**
 * This is the generic KeyStore exception.
 */
public class KeyStoreException extends GeneralSecurityException {

  /**
   * Constructs a `KeyStoreException` with no detail message.
   */
  public KeyStoreException();

  /**
   * Constructs a `KeyStoreException` with the specified detail message.
   * @param msg the detail message.
   */
  public KeyStoreException(String msg);

  /**
   * Creates a `KeyStoreException` with the specified detail message and cause.
   * @param message the detail message (which is saved for later retrieval by the `#getMessage()` method).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public KeyStoreException(String message, Throwable cause);

  /**
   * Creates a `KeyStoreException` with the specified cause and a detail message of `(cause==null ? null : cause.toString())` (which typically contains the class and detail message of `cause`).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public KeyStoreException(Throwable cause);
}
