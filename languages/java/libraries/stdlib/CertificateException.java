import java.security.cert.CertificateException;

/**
 * This exception indicates one of a variety of certificate problems.
 */
public class CertificateException extends GeneralSecurityException {

  /**
   * Constructs a certificate exception with no detail message.
   */
  public CertificateException();

  /**
   * Constructs a certificate exception with the given detail message.
   * @param msg the detail message.
   */
  public CertificateException(String msg);

  /**
   * Creates a `CertificateException` with the specified detail message and cause.
   * @param message the detail message (which is saved for later retrieval by the `#getMessage()` method).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public CertificateException(String message, Throwable cause);

  /**
   * Creates a `CertificateException` with the specified cause and a detail message of `(cause==null ? null : cause.toString())` (which typically contains the class and detail message of `cause`).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public CertificateException(Throwable cause);
}

/**
 * This exception indicates one of a variety of certificate problems.
 */
public class CertificateException extends Exception {

  /**
   * Constructs a certificate exception with no detail message.
   */
  public CertificateException();

  /**
   * Constructs a certificate exception with the given detail message.
   * @param msg the detail message.
   */
  public CertificateException(String msg);
}
