import java.security.cert.CertPathValidatorException;

/**
 * An exception indicating one of a variety of problems encountered when validating a certification path.
 */
public class CertPathValidatorException extends GeneralSecurityException {

  /**
   * Creates a `CertPathValidatorException` with no detail message.
   */
  public CertPathValidatorException();

  /**
   * Creates a `CertPathValidatorException` with the given detail message.
   * @param msg the detail message
   */
  public CertPathValidatorException(String msg);

  /**
   * Creates a `CertPathValidatorException` that wraps the specified throwable.
   * @param cause the cause (which is saved for later retrieval by the `getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public CertPathValidatorException(Throwable cause);

  /**
   * Creates a `CertPathValidatorException` with the specified detail message and cause.
   * @param msg the detail message
   * @param cause the cause (which is saved for later retrieval by the `getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public CertPathValidatorException(String msg, Throwable cause);

  /**
   * Creates a `CertPathValidatorException` with the specified detail message, cause, certification path, and index.
   * @param msg the detail message (or `null` if none)
   * @param cause the cause (or `null` if none)
   * @param certPath the certification path that was in the process of being validated when the error was encountered
   * @param index the index of the certificate in the certification path that caused the error (or -1 if not applicable). Note that the list of certificates in a `CertPath` is zero based.
   * @throws IndexOutOfBoundsException if the index is out of range `(index < -1 || (certPath != null && index >= certPath.getCertificates().size()) `
   * @throws IllegalArgumentException if `certPath` is `null` and `index` is not -1
   */
  public CertPathValidatorException(String msg, Throwable cause, CertPath certPath, int index);

  /**
   * Creates a `CertPathValidatorException` with the specified detail message, cause, certification path, index, and reason.
   * @param msg the detail message (or `null` if none)
   * @param cause the cause (or `null` if none)
   * @param certPath the certification path that was in the process of being validated when the error was encountered
   * @param index the index of the certificate in the certification path that caused the error (or -1 if not applicable). Note that the list of certificates in a `CertPath` is zero based.
   * @param reason the reason the validation failed
   * @throws IndexOutOfBoundsException if the index is out of range `(index < -1 || (certPath != null && index >= certPath.getCertificates().size()) `
   * @throws IllegalArgumentException if `certPath` is `null` and `index` is not -1
   * @throws NullPointerException if `reason` is `null`
   */
  public CertPathValidatorException(String msg, Throwable cause, CertPath certPath, int index, Reason reason);

  /**
   * Returns the certification path that was being validated when the exception was thrown.
   * @return the `CertPath` that was being validated when the exception was thrown (or `null` if not specified)
   */
  public CertPath getCertPath();

  /**
   * Returns the index of the certificate in the certification path that caused the exception to be thrown.
   * @return the index that has been set, or -1 if none has been set
   */
  public int getIndex();

  /**
   * Returns the reason that the validation failed.
   * @return the reason that the validation failed, or `BasicReason.UNSPECIFIED` if a reason has not been specified
   */
  public Reason getReason();
}
