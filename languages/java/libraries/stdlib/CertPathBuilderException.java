import java.security.cert.CertPathBuilderException;

/**
 * An exception indicating one of a variety of problems encountered when building a certification path with a `CertPathBuilder`.
 */
public class CertPathBuilderException extends GeneralSecurityException {

  /**
   * Creates a `CertPathBuilderException` with `null` as its detail message.
   */
  public CertPathBuilderException();

  /**
   * Creates a `CertPathBuilderException` with the given detail message.
   * @param msg the detail message
   */
  public CertPathBuilderException(String msg);

  /**
   * Creates a `CertPathBuilderException` that wraps the specified throwable.
   * @param cause the cause (which is saved for later retrieval by the `getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public CertPathBuilderException(Throwable cause);

  /**
   * Creates a `CertPathBuilderException` with the specified detail message and cause.
   * @param msg the detail message
   * @param cause the cause (which is saved for later retrieval by the `getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public CertPathBuilderException(String msg, Throwable cause);
}
