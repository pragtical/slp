import java.security.cert.CertificateEncodingException;

/**
 * Certificate Encoding Exception.
 */
public class CertificateEncodingException extends CertificateException {

  /**
   * Constructs a CertificateEncodingException with no detail message.
   */
  public CertificateEncodingException();

  /**
   * Constructs a CertificateEncodingException with the specified detail message.
   * @param message the detail message.
   */
  public CertificateEncodingException(String message);

  /**
   * Creates a `CertificateEncodingException` with the specified detail message and cause.
   * @param message the detail message (which is saved for later retrieval by the `#getMessage()` method).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public CertificateEncodingException(String message, Throwable cause);

  /**
   * Creates a `CertificateEncodingException` with the specified cause and a detail message of `(cause==null ? null : cause.toString())` (which typically contains the class and detail message of `cause`).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public CertificateEncodingException(Throwable cause);
}

/**
 * Certificate Encoding Exception.
 */
public class CertificateEncodingException extends CertificateException {

  /**
   * Constructs a CertificateEncodingException with no detail message.
   */
  public CertificateEncodingException();

  /**
   * Constructs a CertificateEncodingException with the specified detail message.
   * @param message the detail message.
   */
  public CertificateEncodingException(String message);
}
