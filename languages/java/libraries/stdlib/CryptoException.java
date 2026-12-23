import javax.crypto.CryptoException;

/**
 * Thrown to indicate a cryptographic failure during processing.
 */
public class CryptoException extends RuntimeException {

  /**
   * Constructs a new `CryptoException` with `null` as its detail message.
   */
  public CryptoException();

  /**
   * Constructs a new `CryptoException` with the specified detail message.
   * @param message the detail message. The detail message is saved for later retrieval by the `#getMessage()` method.
   */
  public CryptoException(String message);

  /**
   * Constructs a new `CryptoException` with the specified detail message and cause.
   * @param message the detail message. The detail message is saved for later retrieval by the `#getMessage()` method.
   * @param cause the cause. The cause is saved for later retrieval by the `#getCause()` method. A `null` value is permitted and indicates that the cause is nonexistent or unknown.
   */
  public CryptoException(String message, Throwable cause);

  /**
   * Constructs a new `CryptoException` with the specified cause and a detail message of `(cause == null ? null : cause.toString())`, which typically contains the class and detail message of `cause`.
   * @param cause the cause. The cause is saved for later retrieval by the `#getCause()` method. A `null` value is permitted and indicates that the cause is nonexistent or unknown.
   */
  public CryptoException(Throwable cause);
}
