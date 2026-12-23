import java.security.cert.TrustAnchor;

/**
 * A trust anchor or most-trusted Certification Authority (CA).
 */
public class TrustAnchor {

  /**
   * Creates an instance of `TrustAnchor` with the specified `X509Certificate` and optional name constraints, which are intended to be used as additional constraints when validating an X.509 certification path.
   * @param trustedCert a trusted `X509Certificate`
   * @param nameConstraints a byte array containing the ASN.1 DER encoding of a NameConstraints extension to be used for checking name constraints. Only the value of the extension is included, not the OID or criticality flag. Specify `null` to omit the parameter.
   * @throws IllegalArgumentException if the name constraints cannot be decoded
   * @throws NullPointerException if the specified `X509Certificate` is `null`
   */
  public TrustAnchor(X509Certificate trustedCert, byte[] nameConstraints);

  /**
   * Creates an instance of `TrustAnchor` where the most-trusted CA is specified as an X500Principal and public key.
   * @param caPrincipal the name of the most-trusted CA as X500Principal
   * @param pubKey the public key of the most-trusted CA
   * @param nameConstraints a byte array containing the ASN.1 DER encoding of a NameConstraints extension to be used for checking name constraints. Only the value of the extension is included, not the OID or criticality flag. Specify `null` to omit the parameter.
   * @throws NullPointerException if the specified `caPrincipal` or `pubKey` parameter is `null`
   */
  public TrustAnchor(X500Principal caPrincipal, PublicKey pubKey, byte[] nameConstraints);

  /**
   * Creates an instance of `TrustAnchor` where the most-trusted CA is specified as a distinguished name and public key.
   * @param caName the X.500 distinguished name of the most-trusted CA in RFC 2253 `String` format
   * @param pubKey the public key of the most-trusted CA
   * @param nameConstraints a byte array containing the ASN.1 DER encoding of a NameConstraints extension to be used for checking name constraints. Only the value of the extension is included, not the OID or criticality flag. Specify `null` to omit the parameter.
   * @throws IllegalArgumentException if the specified `caName` parameter is empty `(caName.length() == 0)` or incorrectly formatted or the name constraints cannot be decoded
   * @throws NullPointerException if the specified `caName` or `pubKey` parameter is `null`
   */
  public TrustAnchor(String caName, PublicKey pubKey, byte[] nameConstraints);

  /**
   * Returns the most-trusted CA certificate.
   * @return a trusted `X509Certificate` or `null` if the trust anchor was not specified as a trusted certificate
   */
  public X509Certificate getTrustedCert();

  /**
   * Returns the name of the most-trusted CA as an X500Principal.
   * @return the X.500 distinguished name of the most-trusted CA, or `null` if the trust anchor was not specified as a trusted public key and name or X500Principal pair
   */
  public X500Principal getCA();

  /**
   * Returns the name of the most-trusted CA in RFC 2253 `String` format.
   * @return the X.500 distinguished name of the most-trusted CA, or `null` if the trust anchor was not specified as a trusted public key and name or X500Principal pair
   */
  public String getCAName();

  /**
   * Returns the public key of the most-trusted CA.
   * @return the public key of the most-trusted CA, or `null` if the trust anchor was not specified as a trusted public key and name or X500Principal pair
   */
  public PublicKey getCAPublicKey();

  /**
   * Returns the name constraints parameter.
   * @return a byte array containing the ASN.1 DER encoding of a NameConstraints extension used for checking name constraints, or `null` if not set.
   */
  public byte[] getNameConstraints();

  /**
   * Returns a formatted string describing the `TrustAnchor`.
   * @return a formatted string describing the `TrustAnchor`
   */
  public String toString();
}
