import java.security.cert.X509CertSelector;

/**
 * A `CertSelector` that selects `X509Certificates` that match all specified criteria.
 */
public class X509CertSelector extends CertSelector {

  /**
   * Creates an `X509CertSelector`.
   */
  public X509CertSelector();

  /**
   * Sets the certificateEquals criterion.
   * @param cert the `X509Certificate` to match (or `null`)
   */
  public void setCertificate(X509Certificate cert);

  /**
   * Sets the serialNumber criterion.
   * @param serial the certificate serial number to match (or `null`)
   */
  public void setSerialNumber(BigInteger serial);

  /**
   * Sets the issuer criterion.
   * @param issuer a distinguished name as X500Principal (or `null`)
   */
  public void setIssuer(X500Principal issuer);

  /**
   * Sets the issuer criterion.
   * @param issuerDN a distinguished name in RFC 2253 format (or `null`)
   * @throws IOException if a parsing error occurs (incorrect form for DN)
   */
  public void setIssuer(String issuerDN);

  /**
   * Sets the issuer criterion.
   * @param issuerDN a byte array containing the distinguished name in ASN.1 DER encoded form (or `null`)
   * @throws IOException if an encoding error occurs (incorrect form for DN)
   */
  public void setIssuer(byte[] issuerDN);

  /**
   * Sets the subject criterion.
   * @param subject a distinguished name as X500Principal (or `null`)
   */
  public void setSubject(X500Principal subject);

  /**
   * Sets the subject criterion.
   * @param subjectDN a distinguished name in RFC 2253 format (or `null`)
   * @throws IOException if a parsing error occurs (incorrect form for DN)
   */
  public void setSubject(String subjectDN);

  /**
   * Sets the subject criterion.
   * @param subjectDN a byte array containing the distinguished name in ASN.1 DER format (or `null`)
   * @throws IOException if an encoding error occurs (incorrect form for DN)
   */
  public void setSubject(byte[] subjectDN);

  /**
   * Sets the subjectKeyIdentifier criterion.
   * @param subjectKeyID the subject key identifier (or `null`)
   */
  public void setSubjectKeyIdentifier(byte[] subjectKeyID);

  /**
   * Sets the authorityKeyIdentifier criterion.
   * @param authorityKeyID the authority key identifier (or `null`)
   */
  public void setAuthorityKeyIdentifier(byte[] authorityKeyID);

  /**
   * Sets the certificateValid criterion.
   * @param certValid the `Date` to check (or `null`)
   */
  public void setCertificateValid(Date certValid);

  /**
   * Sets the privateKeyValid criterion.
   * @param privateKeyValid the `Date` to check (or `null`)
   */
  public void setPrivateKeyValid(Date privateKeyValid);

  /**
   * Sets the subjectPublicKeyAlgID criterion.
   * @param oid The object identifier (OID) of the algorithm to check for (or `null`). An OID is represented by a set of nonnegative integers separated by periods.
   * @throws IOException if the OID is invalid, such as the first component being not 0, 1 or 2 or the second component being greater than 39.
   */
  public void setSubjectPublicKeyAlgID(String oid);

  /**
   * Sets the subjectPublicKey criterion.
   * @param key the subject public key to check for (or `null`)
   */
  public void setSubjectPublicKey(PublicKey key);

  /**
   * Sets the subjectPublicKey criterion.
   * @param key a byte array containing the subject public key in ASN.1 DER form (or `null`)
   * @throws IOException if an encoding error occurs (incorrect form for subject public key)
   */
  public void setSubjectPublicKey(byte[] key);

  /**
   * Sets the keyUsage criterion.
   * @param keyUsage a boolean array in the same format as the boolean array returned by `X509Certificate.getKeyUsage()`. Or `null`.
   */
  public void setKeyUsage(boolean[] keyUsage);

  /**
   * Sets the extendedKeyUsage criterion.
   * @param keyPurposeSet a `Set` of key purpose OIDs in string format (or `null`). Each OID is represented by a set of nonnegative integers separated by periods.
   * @throws IOException if the OID is invalid, such as the first component being not 0, 1 or 2 or the second component being greater than 39.
   */
  public void setExtendedKeyUsage(Set<String> keyPurposeSet);

  /**
   * Enables/disables matching all of the subjectAlternativeNames specified in the `setSubjectAlternativeNames` or `addSubjectAlternativeName` methods.
   * @param matchAllNames if `true`, the flag is enabled; if `false`, the flag is disabled.
   */
  public void setMatchAllSubjectAltNames(boolean matchAllNames);

  /**
   * Sets the subjectAlternativeNames criterion.
   * @param names a `Collection` of names (or `null`)
   * @throws IOException if a parsing error occurs
   */
  public void setSubjectAlternativeNames(Collection<List<?>> names);

  /**
   * Adds a name to the subjectAlternativeNames criterion.
   * @param type the name type (0-8, as specified in RFC 5280, section 4.2.1.6)
   * @param name the name in string form (not `null`)
   * @throws IOException if a parsing error occurs
   */
  public void addSubjectAlternativeName(int type, String name);

  /**
   * Adds a name to the subjectAlternativeNames criterion.
   * @param type the name type (0-8, as listed above)
   * @param name a byte array containing the name in ASN.1 DER encoded form
   * @throws IOException if a parsing error occurs
   */
  public void addSubjectAlternativeName(int type, byte[] name);

  /**
   * Sets the name constraints criterion.
   * @throws IOException if a parsing error occurs
   */
  public void setNameConstraints(byte[] bytes);

  /**
   * Sets the basic constraints constraint.
   * @param minMaxPathLen the value for the basic constraints constraint
   * @throws IllegalArgumentException if the value is less than -2
   */
  public void setBasicConstraints(int minMaxPathLen);

  /**
   * Sets the policy constraint.
   * @param certPolicySet a `Set` of certificate policy OIDs in string format (or `null`). Each OID is represented by a set of nonnegative integers separated by periods.
   * @throws IOException if a parsing error occurs on the OID such as the first component is not 0, 1 or 2 or the second component is greater than 39.
   */
  public void setPolicy(Set<String> certPolicySet);

  /**
   * Sets the pathToNames criterion.
   * @param names a `Collection` with one entry per name (or `null`)
   * @throws IOException if a parsing error occurs
   */
  public void setPathToNames(Collection<List<?>> names);

  /**
   * Adds a name to the pathToNames criterion.
   * @param type the name type (0-8, as specified in RFC 5280, section 4.2.1.6)
   * @param name the name in string form
   * @throws IOException if a parsing error occurs
   */
  public void addPathToName(int type, String name);

  /**
   * Adds a name to the pathToNames criterion.
   * @param type the name type (0-8, as specified in RFC 5280, section 4.2.1.6)
   * @param name a byte array containing the name in ASN.1 DER encoded form
   * @throws IOException if a parsing error occurs
   */
  public void addPathToName(int type, byte[] name);

  /**
   * Returns the certificateEquals criterion.
   * @return the `X509Certificate` to match (or `null`)
   */
  public X509Certificate getCertificate();

  /**
   * Returns the serialNumber criterion.
   * @return the certificate serial number to match (or `null`)
   */
  public BigInteger getSerialNumber();

  /**
   * Returns the issuer criterion as an `X500Principal`.
   * @return the required issuer distinguished name as X500Principal (or `null`)
   */
  public X500Principal getIssuer();

  /**
   * Returns the issuer criterion as a `String`.
   * @return the required issuer distinguished name in RFC 2253 format (or `null`)
   */
  public String getIssuerAsString();

  /**
   * Returns the issuer criterion as a byte array.
   * @return a byte array containing the required issuer distinguished name in ASN.1 DER format (or `null`)
   * @throws IOException if an encoding error occurs
   */
  public byte[] getIssuerAsBytes();

  /**
   * Returns the subject criterion as an `X500Principal`.
   * @return the required subject distinguished name as X500Principal (or `null`)
   */
  public X500Principal getSubject();

  /**
   * Returns the subject criterion as a `String`.
   * @return the required subject distinguished name in RFC 2253 format (or `null`)
   */
  public String getSubjectAsString();

  /**
   * Returns the subject criterion as a byte array.
   * @return a byte array containing the required subject distinguished name in ASN.1 DER format (or `null`)
   * @throws IOException if an encoding error occurs
   */
  public byte[] getSubjectAsBytes();

  /**
   * Returns the subjectKeyIdentifier criterion.
   * @return the key identifier (or `null`)
   */
  public byte[] getSubjectKeyIdentifier();

  /**
   * Returns the authorityKeyIdentifier criterion.
   * @return the key identifier (or `null`)
   */
  public byte[] getAuthorityKeyIdentifier();

  /**
   * Returns the certificateValid criterion.
   * @return the `Date` to check (or `null`)
   */
  public Date getCertificateValid();

  /**
   * Returns the privateKeyValid criterion.
   * @return the `Date` to check (or `null`)
   */
  public Date getPrivateKeyValid();

  /**
   * Returns the subjectPublicKeyAlgID criterion.
   * @return the object identifier (OID) of the signature algorithm to check for (or `null`). An OID is represented by a set of nonnegative integers separated by periods.
   */
  public String getSubjectPublicKeyAlgID();

  /**
   * Returns the subjectPublicKey criterion.
   * @return the subject public key to check for (or `null`)
   */
  public PublicKey getSubjectPublicKey();

  /**
   * Returns the keyUsage criterion.
   * @return a boolean array in the same format as the boolean array returned by `X509Certificate.getKeyUsage()`. Or `null`.
   */
  public boolean[] getKeyUsage();

  /**
   * Returns the extendedKeyUsage criterion.
   * @return an immutable `Set` of key purpose OIDs in string format (or `null`)
   */
  public Set<String> getExtendedKeyUsage();

  /**
   * Indicates if the `X509Certificate` must contain all or at least one of the subjectAlternativeNames specified in the `setSubjectAlternativeNames` or `addSubjectAlternativeName` methods.
   * @return `true` if the flag is enabled; `false` if the flag is disabled. The flag is `true` by default.
   */
  public boolean getMatchAllSubjectAltNames();

  /**
   * Returns a copy of the subjectAlternativeNames criterion.
   * @return a `Collection` of names (or `null`)
   */
  public Collection<List<?>> getSubjectAlternativeNames();

  /**
   * Returns the name constraints criterion.
   * @return a byte array containing the ASN.1 DER encoding of a NameConstraints extension used for checking name constraints. `null` if no name constraints check will be performed.
   */
  public byte[] getNameConstraints();

  /**
   * Returns the basic constraints constraint.
   * @return the value for the basic constraints constraint
   */
  public int getBasicConstraints();

  /**
   * Returns the policy criterion.
   * @return an immutable `Set` of certificate policy OIDs in string format (or `null`)
   */
  public Set<String> getPolicy();

  /**
   * Returns a copy of the pathToNames criterion.
   * @return a `Collection` of names (or `null`)
   */
  public Collection<List<?>> getPathToNames();

  /**
   * Return a printable representation of the `CertSelector`.
   * @return a `String` describing the contents of the `CertSelector`
   */
  public String toString();

  /**
   * Decides whether a `Certificate` should be selected.
   * @param cert the `Certificate` to be checked
   * @return `true` if the `Certificate` should be selected, `false` otherwise
   */
  public boolean match(Certificate cert);

  /**
   * Returns a copy of this object.
   * @return the copy
   */
  public Object clone();
}
