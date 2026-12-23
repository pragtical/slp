import java.security.cert.CertificateParsingException;

/**
 * Certificate Parsing Exception.
 */
public class CertificateParsingException extends CertificateException {

  /**
   * Constructs a CertificateParsingException with no detail message.
   */
  public CertificateParsingException();

  /**
   * Constructs a CertificateParsingException with the specified detail message.
   * @param message the detail message.
   */
  public CertificateParsingException(String message);

  /**
   * Creates a `CertificateParsingException` with the specified detail message and cause.
   * @param message the detail message (which is saved for later retrieval by the `#getMessage()` method).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public CertificateParsingException(String message, Throwable cause);

  /**
   * Creates a `CertificateParsingException` with the specified cause and a detail message of `(cause==null ? null : cause.toString())` (which typically contains the class and detail message of `cause`).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public CertificateParsingException(Throwable cause);
}

/**
 * Certificate Parsing Exception.
 */
public class CertificateParsingException extends CertificateException {

  /**
   * Constructs a CertificateParsingException with no detail message.
   */
  public CertificateParsingException();

  /**
   * Constructs a CertificateParsingException with the specified detail message.
   * @param message the detail message.
   */
  public CertificateParsingException(String message);
}
