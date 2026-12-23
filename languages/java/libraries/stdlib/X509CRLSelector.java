import java.security.cert.X509CRLSelector;

/**
 * A `CRLSelector` that selects `X509CRLs` that match all specified criteria.
 */
public class X509CRLSelector extends CRLSelector {

  /**
   * Creates an `X509CRLSelector`.
   */
  public X509CRLSelector();

  /**
   * Sets the issuerNames criterion.
   * @param issuers a `Collection` of X500Principals (or `null`)
   */
  public void setIssuers(Collection<X500Principal> issuers);

  /**
   * Note: use `#setIssuers(Collection)` instead or only specify the byte array form of distinguished names when using this method.
   * @param names a `Collection` of names (or `null`)
   * @throws IOException if a parsing error occurs
   */
  public void setIssuerNames(Collection<?> names);

  /**
   * Adds a name to the issuerNames criterion.
   * @param issuer the issuer as X500Principal
   */
  public void addIssuer(X500Principal issuer);

  /**
   * Adds a name to the issuerNames criterion.
   * @param name the name in RFC 2253 form
   * @throws IOException if a parsing error occurs
   */
  public void addIssuerName(String name);

  /**
   * Adds a name to the issuerNames criterion.
   * @param name a byte array containing the name in ASN.1 DER encoded form
   * @throws IOException if a parsing error occurs
   */
  public void addIssuerName(byte[] name);

  /**
   * Sets the minCRLNumber criterion.
   * @param minCRL the minimum CRL number accepted (or `null`)
   */
  public void setMinCRLNumber(BigInteger minCRL);

  /**
   * Sets the maxCRLNumber criterion.
   * @param maxCRL the maximum CRL number accepted (or `null`)
   */
  public void setMaxCRLNumber(BigInteger maxCRL);

  /**
   * Sets the dateAndTime criterion.
   * @param dateAndTime the `Date` to match against (or `null`)
   */
  public void setDateAndTime(Date dateAndTime);

  /**
   * Sets the certificate being checked.
   * @param cert the `X509Certificate` being checked (or `null`)
   */
  public void setCertificateChecking(X509Certificate cert);

  /**
   * Returns the issuerNames criterion.
   * @return an unmodifiable `Collection` of names (or `null`)
   */
  public Collection<X500Principal> getIssuers();

  /**
   * Returns a copy of the issuerNames criterion.
   * @return a `Collection` of names (or `null`)
   */
  public Collection<Object> getIssuerNames();

  /**
   * Returns the minCRLNumber criterion.
   * @return the minimum CRL number accepted (or `null`)
   */
  public BigInteger getMinCRL();

  /**
   * Returns the maxCRLNumber criterion.
   * @return the maximum CRL number accepted (or `null`)
   */
  public BigInteger getMaxCRL();

  /**
   * Returns the dateAndTime criterion.
   * @return the `Date` to match against (or `null`)
   */
  public Date getDateAndTime();

  /**
   * Returns the certificate being checked.
   * @return the certificate being checked (or `null`)
   */
  public X509Certificate getCertificateChecking();

  /**
   * Returns a printable representation of the `X509CRLSelector`.
   * @return a `String` describing the contents of the `X509CRLSelector`.
   */
  public String toString();

  /**
   * Decides whether a `CRL` should be selected.
   * @param crl the `CRL` to be checked
   * @return `true` if the `CRL` should be selected, `false` otherwise
   */
  public boolean match(CRL crl);

  /**
   * Returns a copy of this object.
   * @return the copy
   */
  public Object clone();
}
