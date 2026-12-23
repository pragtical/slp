import java.security.ProviderException;

/**
 * A runtime exception for `Provider` exceptions (such as misconfiguration errors or unrecoverable internal errors), which may be subclassed by Providers to throw specialized, provider-specific runtime errors.
 */
public class ProviderException extends RuntimeException {

  /**
   * Constructs a `ProviderException` with no detail message.
   */
  public ProviderException();

  /**
   * Constructs a `ProviderException` with the specified detail message.
   * @param s the detail message.
   */
  public ProviderException(String s);

  /**
   * Creates a `ProviderException` with the specified detail message and cause.
   * @param message the detail message (which is saved for later retrieval by the `#getMessage()` method).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public ProviderException(String message, Throwable cause);

  /**
   * Creates a `ProviderException` with the specified cause and a detail message of `(cause==null ? null : cause.toString())` (which typically contains the class and detail message of `cause`).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public ProviderException(Throwable cause);
}
