import java.security.cert.PKIXRevocationChecker;

/**
 * A `PKIXCertPathChecker` for checking the revocation status of certificates with the PKIX algorithm.
 */
public class PKIXRevocationChecker extends PKIXCertPathChecker {

  /**
   * Sets the URI that identifies the location of the OCSP responder.
   * @param uri the responder URI
   */
  public void setOcspResponder(URI uri);

  /**
   * Gets the URI that identifies the location of the OCSP responder.
   * @return the responder URI, or `null` if not set
   */
  public URI getOcspResponder();

  /**
   * Sets the OCSP responder's certificate.
   * @param cert the responder's certificate
   */
  public void setOcspResponderCert(X509Certificate cert);

  /**
   * Gets the OCSP responder's certificate.
   * @return the responder's certificate, or `null` if not set
   */
  public X509Certificate getOcspResponderCert();

  /**
   * Sets the optional OCSP request extensions.
   * @param extensions a list of extensions. The list is copied to protect against subsequent modification.
   */
  public void setOcspExtensions(List<Extension> extensions);

  /**
   * Gets the optional OCSP request extensions.
   * @return an unmodifiable list of extensions. The list is empty if no extensions have been specified.
   */
  public List<Extension> getOcspExtensions();

  /**
   * Sets the OCSP responses.
   * @param responses a map of OCSP responses. Each key is an `X509Certificate` that maps to the corresponding DER-encoded OCSP response for that certificate. A deep copy of the map is performed to protect against subsequent modification.
   */
  public void setOcspResponses(Map<X509Certificate, byte[]> responses);

  /**
   * Gets the OCSP responses.
   */
  public Map<X509Certificate, byte[]> getOcspResponses();

  /**
   * Sets the revocation options.
   * @param options a set of revocation options. The set is copied to protect against subsequent modification.
   */
  public void setOptions(Set<Option> options);

  /**
   * Gets the revocation options.
   * @return an unmodifiable set of revocation options. The set is empty if no options have been specified.
   */
  public Set<Option> getOptions();

  /**
   * Returns a list containing the exceptions that are ignored by the revocation checker when the `SOFT_FAIL` option is set.
   * @return an unmodifiable list containing the ignored exceptions. The list is empty if no exceptions have been ignored.
   */
  public List<CertPathValidatorException> getSoftFailExceptions();

  /**
   * Returns a clone of this object.
   * @return a copy of this `PKIXCertPathChecker`
   */
  public PKIXRevocationChecker clone();
}
