import java.security.cert.CRLException;

/**
 * CRL (Certificate Revocation List) Exception.
 */
public class CRLException extends GeneralSecurityException {

  /**
   * Constructs a CRLException with no detail message.
   */
  public CRLException();

  /**
   * Constructs a CRLException with the specified detail message.
   * @param message the detail message.
   */
  public CRLException(String message);

  /**
   * Creates a `CRLException` with the specified detail message and cause.
   * @param message the detail message (which is saved for later retrieval by the `#getMessage()` method).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public CRLException(String message, Throwable cause);

  /**
   * Creates a `CRLException` with the specified cause and a detail message of `(cause==null ? null : cause.toString())` (which typically contains the class and detail message of `cause`).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public CRLException(Throwable cause);
}
