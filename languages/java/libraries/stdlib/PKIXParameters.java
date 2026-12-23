import java.security.cert.PKIXParameters;

/**
 * Parameters used as input for the PKIX `CertPathValidator` algorithm.
 */
public class PKIXParameters extends CertPathParameters {

  /**
   * Creates an instance of `PKIXParameters` with the specified `Set` of most-trusted CAs.
   * @param trustAnchors a `Set` of `TrustAnchor`s
   * @throws InvalidAlgorithmParameterException if the specified `Set` is empty `(trustAnchors.isEmpty() == true)`
   * @throws NullPointerException if the specified `Set` is `null`
   * @throws ClassCastException if any of the elements in the `Set` are not of type `java.security.cert.TrustAnchor`
   */
  public PKIXParameters(Set<TrustAnchor> trustAnchors);

  /**
   * Creates an instance of `PKIXParameters` that populates the set of most-trusted CAs from the trusted certificate entries contained in the specified `KeyStore`.
   * @param keystore a `KeyStore` from which the set of most-trusted CAs will be populated
   * @throws KeyStoreException if the keystore has not been initialized
   * @throws InvalidAlgorithmParameterException if the keystore does not contain at least one trusted certificate entry
   * @throws NullPointerException if the keystore is `null`
   */
  public PKIXParameters(KeyStore keystore);

  /**
   * Returns an immutable `Set` of the most-trusted CAs.
   * @return an immutable `Set` of `TrustAnchor`s (never `null`)
   */
  public Set<TrustAnchor> getTrustAnchors();

  /**
   * Sets the `Set` of most-trusted CAs.
   * @param trustAnchors a `Set` of `TrustAnchor`s
   * @throws InvalidAlgorithmParameterException if the specified `Set` is empty `(trustAnchors.isEmpty() == true)`
   * @throws NullPointerException if the specified `Set` is `null`
   * @throws ClassCastException if any of the elements in the set are not of type `java.security.cert.TrustAnchor`
   */
  public void setTrustAnchors(Set<TrustAnchor> trustAnchors);

  /**
   * Returns an immutable `Set` of initial policy identifiers (OID strings), indicating that any one of these policies would be acceptable to the certificate user for the purposes of certification path processing.
   * @return an immutable `Set` of initial policy OIDs in `String` format, or an empty `Set` (implying any policy is acceptable). Never returns `null`.
   */
  public Set<String> getInitialPolicies();

  /**
   * Sets the `Set` of initial policy identifiers (OID strings), indicating that any one of these policies would be acceptable to the certificate user for the purposes of certification path processing.
   * @param initialPolicies a `Set` of initial policy OIDs in `String` format (or `null`)
   * @throws ClassCastException if any of the elements in the set are not of type `String`
   */
  public void setInitialPolicies(Set<String> initialPolicies);

  /**
   * Sets the list of `CertStore`s to be used in finding certificates and CRLs.
   * @param stores a `List` of `CertStore`s (or `null`)
   * @throws ClassCastException if any of the elements in the list are not of type `java.security.cert.CertStore`
   */
  public void setCertStores(List<CertStore> stores);

  /**
   * Adds a `CertStore` to the end of the list of `CertStore`s used in finding certificates and CRLs.
   * @param store the `CertStore` to add. If `null`, the store is ignored (not added to list).
   */
  public void addCertStore(CertStore store);

  /**
   * Returns an immutable `List` of `CertStore`s that are used to find certificates and CRLs.
   * @return an immutable `List` of `CertStore`s (may be empty, but never `null`)
   */
  public List<CertStore> getCertStores();

  /**
   * Sets the RevocationEnabled flag.
   * @param val the new value of the RevocationEnabled flag
   */
  public void setRevocationEnabled(boolean val);

  /**
   * Checks the RevocationEnabled flag.
   * @return the current value of the RevocationEnabled flag
   */
  public boolean isRevocationEnabled();

  /**
   * Sets the ExplicitPolicyRequired flag.
   * @param val `true` if explicit policy is to be required, `false` otherwise
   */
  public void setExplicitPolicyRequired(boolean val);

  /**
   * Checks if explicit policy is required.
   * @return `true` if explicit policy is required, `false` otherwise
   */
  public boolean isExplicitPolicyRequired();

  /**
   * Sets the PolicyMappingInhibited flag.
   * @param val `true` if policy mapping is to be inhibited, `false` otherwise
   */
  public void setPolicyMappingInhibited(boolean val);

  /**
   * Checks if policy mapping is inhibited.
   * @return true if policy mapping is inhibited, false otherwise
   */
  public boolean isPolicyMappingInhibited();

  /**
   * Sets state to determine if the any policy OID should be processed if it is included in a certificate.
   * @param val `true` if the any policy OID is to be inhibited, `false` otherwise
   */
  public void setAnyPolicyInhibited(boolean val);

  /**
   * Checks whether the any policy OID should be processed if it is included in a certificate.
   * @return `true` if the any policy OID is inhibited, `false` otherwise
   */
  public boolean isAnyPolicyInhibited();

  /**
   * Sets the PolicyQualifiersRejected flag.
   * @param qualifiersRejected the new value of the PolicyQualifiersRejected flag
   */
  public void setPolicyQualifiersRejected(boolean qualifiersRejected);

  /**
   * Gets the PolicyQualifiersRejected flag.
   * @return the current value of the PolicyQualifiersRejected flag
   */
  public boolean getPolicyQualifiersRejected();

  /**
   * Returns the time for which the validity of the certification path should be determined.
   * @return the `Date`, or `null` if not set
   */
  public Date getDate();

  /**
   * Sets the time for which the validity of the certification path should be determined.
   * @param date the `Date`, or `null` for the current time
   */
  public void setDate(Date date);

  /**
   * Sets a `List` of additional certification path checkers.
   * @param checkers a `List` of `PKIXCertPathChecker`s. May be `null`, in which case no additional checkers will be used.
   * @throws ClassCastException if any of the elements in the list are not of type `java.security.cert.PKIXCertPathChecker`
   */
  public void setCertPathCheckers(List<PKIXCertPathChecker> checkers);

  /**
   * Returns the `List` of certification path checkers.
   * @return an immutable `List` of `PKIXCertPathChecker`s (may be empty, but not `null`)
   */
  public List<PKIXCertPathChecker> getCertPathCheckers();

  /**
   * Adds a `PKIXCertPathChecker` to the list of certification path checkers.
   * @param checker a `PKIXCertPathChecker` to add to the list of checks. If `null`, the checker is ignored (not added to list).
   */
  public void addCertPathChecker(PKIXCertPathChecker checker);

  /**
   * Returns the signature provider's name, or `null` if not set.
   * @return the signature provider's name (or `null`)
   */
  public String getSigProvider();

  /**
   * Sets the signature provider's name.
   * @param sigProvider the signature provider's name (or `null`)
   */
  public void setSigProvider(String sigProvider);

  /**
   * Returns the required constraints on the target certificate.
   * @return a `CertSelector` specifying the constraints on the target certificate (or `null`)
   */
  public CertSelector getTargetCertConstraints();

  /**
   * Sets the required constraints on the target certificate.
   * @param selector a `CertSelector` specifying the constraints on the target certificate (or `null`)
   */
  public void setTargetCertConstraints(CertSelector selector);

  /**
   * Makes a copy of this `PKIXParameters` object.
   * @return a copy of this `PKIXParameters` object
   */
  public Object clone();

  /**
   * Returns a formatted string describing the parameters.
   * @return a formatted string describing the parameters.
   */
  public String toString();
}
