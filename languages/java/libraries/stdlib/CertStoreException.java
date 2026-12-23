import java.security.cert.CertStoreException;

/**
 * An exception indicating one of a variety of problems retrieving certificates and CRLs from a `CertStore`.
 */
public class CertStoreException extends GeneralSecurityException {

  /**
   * Creates a `CertStoreException` with `null` as its detail message.
   */
  public CertStoreException();

  /**
   * Creates a `CertStoreException` with the given detail message.
   * @param msg the detail message
   */
  public CertStoreException(String msg);

  /**
   * Creates a `CertStoreException` that wraps the specified throwable.
   * @param cause the cause (which is saved for later retrieval by the `getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public CertStoreException(Throwable cause);

  /**
   * Creates a `CertStoreException` with the specified detail message and cause.
   * @param msg the detail message
   * @param cause the cause (which is saved for later retrieval by the `getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public CertStoreException(String msg, Throwable cause);
}
