import java.security.cert.CertificateRevokedException;

/**
 * An exception that indicates an X.509 certificate is revoked.
 */
public class CertificateRevokedException extends CertificateException {

  /**
   * Constructs a `CertificateRevokedException` with the specified revocation date, reason code, authority name, and map of extensions.
   * @param revocationDate the date on which the certificate was revoked. The date is copied to protect against subsequent modification.
   * @param reason the revocation reason
   * @param authority the `X500Principal` that represents the name of the authority that signed the certificate's revocation status information
   * @param extensions a map of X.509 Extensions. Each key is an OID String that maps to the corresponding Extension. The map is copied to prevent subsequent modification.
   * @throws NullPointerException if `revocationDate`, `reason`, `authority`, or `extensions` is `null`
   * @throws ClassCastException if `extensions` contains an incorrectly typed key or value
   */
  public CertificateRevokedException(Date revocationDate, CRLReason reason, X500Principal authority, Map<String, Extension> extensions);

  /**
   * Returns the date on which the certificate was revoked.
   * @return the revocation date
   */
  public Date getRevocationDate();

  /**
   * Returns the reason the certificate was revoked.
   * @return the revocation reason
   */
  public CRLReason getRevocationReason();

  /**
   * Returns the name of the authority that signed the certificate's revocation status information.
   * @return the `X500Principal` that represents the name of the authority that signed the certificate's revocation status information
   */
  public X500Principal getAuthorityName();

  /**
   * Returns the invalidity date, as specified in the Invalidity Date extension of this `CertificateRevokedException`.
   * @return the invalidity date, or `null` if not specified
   */
  public Date getInvalidityDate();

  /**
   * Returns a map of X.509 extensions containing additional information about the revoked certificate, such as the Invalidity Date Extension.
   * @return an unmodifiable map of X.509 extensions, or an empty map if there are no extensions
   */
  public Map<String, Extension> getExtensions();

  /**
   * Returns the detail message string of this throwable.
   * @return the detail message string of this `Throwable` instance (which may be `null`).
   */
  public String getMessage();
}
