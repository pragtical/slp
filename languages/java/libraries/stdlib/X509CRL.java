import java.security.cert.X509CRL;

/**
 * Abstract class for an X.509 Certificate Revocation List (CRL).
 */
public class X509CRL extends CRL, X509Extension, BinaryEncodable {

  /**
   * Compares this CRL for equality with the given object.
   * @param other the object to test for equality with this CRL.
   * @return true iff the encoded forms of the two CRLs match, false otherwise.
   */
  public boolean equals(Object other);

  /**
   * {@return a hashcode value for this CRL from its encoded form}
   */
  public int hashCode();

  /**
   * Returns the ASN.1 DER-encoded form of this CRL.
   * @return the encoded form of this certificate
   * @throws CRLException if an encoding error occurs.
   */
  public byte[] getEncoded();

  /**
   * Verifies that this CRL was signed using the private key that corresponds to the given public key.
   * @param key the PublicKey used to carry out the verification.
   * @throws NoSuchAlgorithmException on unsupported signature algorithms.
   * @throws InvalidKeyException on incorrect key.
   * @throws NoSuchProviderException if there's no default provider.
   * @throws SignatureException on signature errors.
   * @throws CRLException on encoding errors.
   */
  public void verify(PublicKey key);

  /**
   * Verifies that this CRL was signed using the private key that corresponds to the given public key.
   * @param key the PublicKey used to carry out the verification.
   * @param sigProvider the name of the signature provider.
   * @throws NoSuchAlgorithmException on unsupported signature algorithms.
   * @throws InvalidKeyException on incorrect key.
   * @throws NoSuchProviderException on incorrect provider.
   * @throws SignatureException on signature errors.
   * @throws CRLException on encoding errors.
   */
  public void verify(PublicKey key, String sigProvider);

  /**
   * Verifies that this CRL was signed using the private key that corresponds to the given public key.
   * @param key the PublicKey used to carry out the verification.
   * @param sigProvider the signature provider.
   * @throws NoSuchAlgorithmException on unsupported signature algorithms.
   * @throws InvalidKeyException on incorrect key.
   * @throws SignatureException on signature errors.
   * @throws CRLException on encoding errors.
   */
  public void verify(PublicKey key, Provider sigProvider);

  /**
   * Gets the `version` (version number) value from the CRL.
   * @return the version number, i.e. 1 or 2.
   */
  public int getVersion();

  /**
   * Gets the `issuer` (issuer distinguished name) value from the CRL.
   * @return a Principal whose name is the issuer distinguished name.
   */
  public Principal getIssuerDN();

  /**
   * Returns the issuer (issuer distinguished name) value from the CRL as an `X500Principal`.
   * @return an `X500Principal` representing the issuer distinguished name
   */
  public X500Principal getIssuerX500Principal();

  /**
   * Gets the `thisUpdate` date from the CRL.
   * @return the `thisUpdate` date from the CRL.
   */
  public Date getThisUpdate();

  /**
   * Gets the `nextUpdate` date from the CRL.
   * @return the `nextUpdate` date from the CRL, or null if not present.
   */
  public Date getNextUpdate();

  /**
   * Gets the CRL entry, if any, with the given certificate serialNumber.
   * @param serialNumber the serial number of the certificate for which a CRL entry is to be looked up
   * @return the entry with the given serial number, or null if no such entry exists in this CRL.
   */
  public X509CRLEntry getRevokedCertificate(BigInteger serialNumber);

  /**
   * Get the CRL entry, if any, for the given certificate.
   * @param certificate the certificate for which a CRL entry is to be looked up
   * @return the entry for the given certificate, or null if no such entry exists in this CRL.
   * @throws NullPointerException if certificate is null
   */
  public X509CRLEntry getRevokedCertificate(X509Certificate certificate);

  /**
   * Gets all the entries from this CRL.
   * @return all the entries or null if there are none present.
   */
  public Set<? extends X509CRLEntry> getRevokedCertificates();

  /**
   * Gets the DER-encoded CRL information, the `tbsCertList` from this CRL.
   * @return the DER-encoded CRL information.
   * @throws CRLException if an encoding error occurs.
   */
  public byte[] getTBSCertList();

  /**
   * Gets the `signature` value (the raw signature bits) from the CRL.
   * @return the signature.
   */
  public byte[] getSignature();

  /**
   * Gets the signature algorithm name for the CRL signature algorithm.
   * @return the signature algorithm name.
   */
  public String getSigAlgName();

  /**
   * Gets the signature algorithm OID string from the CRL.
   * @return the signature algorithm OID string.
   */
  public String getSigAlgOID();

  /**
   * Gets the DER-encoded signature algorithm parameters from this CRL's signature algorithm.
   * @return the DER-encoded signature algorithm parameters, or null if no parameters are present.
   */
  public byte[] getSigAlgParams();
}
