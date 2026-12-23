import javax.crypto.DecapsulateException;

/**
 * An exception that is thrown by the `javax.crypto.KEM.Decapsulator#decapsulate` method to denote an error during decapsulation.
 */
public class DecapsulateException extends GeneralSecurityException {

  /**
   * Creates a `DecapsulateException` with the specified detail message.
   * @param message the detail message (which is saved for later retrieval by the `#getMessage()` method).
   */
  public DecapsulateException(String message);

  /**
   * Creates a `DecapsulateException` with the specified detail message and cause.
   * @param message the detail message (which is saved for later retrieval by the `#getMessage()` method).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public DecapsulateException(String message, Throwable cause);
}
