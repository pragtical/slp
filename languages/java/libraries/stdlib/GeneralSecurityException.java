import java.security.GeneralSecurityException;

/**
 * The `GeneralSecurityException` class is a generic security exception class that provides type safety for all the security-related exception classes that extend from it.
 */
public class GeneralSecurityException extends Exception {

  /**
   * Constructs a `GeneralSecurityException` with no detail message.
   */
  public GeneralSecurityException();

  /**
   * Constructs a `GeneralSecurityException` with the specified detail message.
   * @param msg the detail message.
   */
  public GeneralSecurityException(String msg);

  /**
   * Creates a `GeneralSecurityException` with the specified detail message and cause.
   * @param message the detail message (which is saved for later retrieval by the `#getMessage()` method).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public GeneralSecurityException(String message, Throwable cause);

  /**
   * Creates a `GeneralSecurityException` with the specified cause and a detail message of `(cause==null ? null : cause.toString())` (which typically contains the class and detail message of `cause`).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public GeneralSecurityException(Throwable cause);
}
