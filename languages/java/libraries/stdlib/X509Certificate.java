import java.security.cert.X509Certificate;

/**
 * Abstract class for X.509 certificates.
 */
public class X509Certificate extends Certificate, X509Extension, BinaryEncodable {

  /**
   * Checks that the certificate is currently valid.
   * @throws CertificateExpiredException if the certificate has expired.
   * @throws CertificateNotYetValidException if the certificate is not yet valid.
   */
  public void checkValidity();

  /**
   * Checks that the given date is within the certificate's validity period.
   * @param date the Date to check against to see if this certificate is valid at that date/time.
   * @throws CertificateExpiredException if the certificate has expired with respect to the `date` supplied.
   * @throws CertificateNotYetValidException if the certificate is not yet valid with respect to the `date` supplied.
   */
  public void checkValidity(Date date);

  /**
   * Gets the `version` (version number) value from the certificate.
   * @return the version number, i.e. 1, 2 or 3.
   */
  public int getVersion();

  /**
   * Gets the `serialNumber` value from the certificate.
   * @return the serial number.
   */
  public BigInteger getSerialNumber();

  /**
   * Gets the `issuer` (issuer distinguished name) value from the certificate.
   * @return a Principal whose name is the issuer distinguished name.
   */
  public Principal getIssuerDN();

  /**
   * Returns the issuer (issuer distinguished name) value from the certificate as an `X500Principal`.
   * @return an `X500Principal` representing the issuer distinguished name
   */
  public X500Principal getIssuerX500Principal();

  /**
   * Gets the `subject` (subject distinguished name) value from the certificate.
   * @return a Principal whose name is the subject name.
   */
  public Principal getSubjectDN();

  /**
   * Returns the subject (subject distinguished name) value from the certificate as an `X500Principal`.
   * @return an `X500Principal` representing the subject distinguished name
   */
  public X500Principal getSubjectX500Principal();

  /**
   * Gets the `notBefore` date from the validity period of the certificate.
   * @return the start date of the validity period.
   */
  public Date getNotBefore();

  /**
   * Gets the `notAfter` date from the validity period of the certificate.
   * @return the end date of the validity period.
   */
  public Date getNotAfter();

  /**
   * Gets the DER-encoded certificate information, the `tbsCertificate` from this certificate.
   * @return the DER-encoded certificate information.
   * @throws CertificateEncodingException if an encoding error occurs.
   */
  public byte[] getTBSCertificate();

  /**
   * Gets the `signature` value (the raw signature bits) from the certificate.
   * @return the signature.
   */
  public byte[] getSignature();

  /**
   * Gets the signature algorithm name for the certificate signature algorithm.
   * @return the signature algorithm name.
   */
  public String getSigAlgName();

  /**
   * Gets the signature algorithm OID string from the certificate.
   * @return the signature algorithm OID string.
   */
  public String getSigAlgOID();

  /**
   * Gets the DER-encoded signature algorithm parameters from this certificate's signature algorithm.
   * @return the DER-encoded signature algorithm parameters, or null if no parameters are present.
   */
  public byte[] getSigAlgParams();

  /**
   * Gets the `issuerUniqueID` value from the certificate.
   * @return the issuer unique identifier or null if it is not present in the certificate.
   */
  public boolean[] getIssuerUniqueID();

  /**
   * Gets the `subjectUniqueID` value from the certificate.
   * @return the subject unique identifier or null if it is not present in the certificate.
   */
  public boolean[] getSubjectUniqueID();

  /**
   * Gets a boolean array representing bits of the `KeyUsage` extension, (OID = 2.5.29.15).
   */
  public boolean[] getKeyUsage();

  /**
   * Gets an unmodifiable list of Strings representing the OBJECT IDENTIFIERs of the `ExtKeyUsageSyntax` field of the extended key usage extension, (OID = 2.5.29.37).
   * @return the ExtendedKeyUsage extension of this certificate, as an unmodifiable list of object identifiers represented as Strings. Returns null if this certificate does not contain an ExtendedKeyUsage extension.
   * @throws CertificateParsingException if the extension cannot be decoded
   */
  public List<String> getExtendedKeyUsage();

  /**
   * Gets the certificate constraints path length from the critical `BasicConstraints` extension, (OID = 2.5.29.19).
   */
  public int getBasicConstraints();

  /**
   * Gets an immutable collection of subject alternative names from the `SubjectAltName` extension, (OID = 2.5.29.17).
   * @return an immutable `Collection` of subject alternative names (or `null`)
   * @throws CertificateParsingException if the extension cannot be decoded
   */
  public Collection<List<?>> getSubjectAlternativeNames();

  /**
   * Gets an immutable collection of issuer alternative names from the `IssuerAltName` extension, (OID = 2.5.29.18).
   * @return an immutable `Collection` of issuer alternative names (or `null`)
   * @throws CertificateParsingException if the extension cannot be decoded
   */
  public Collection<List<?>> getIssuerAlternativeNames();

  /**
   * Verifies that this certificate was signed using the private key that corresponds to the specified public key.
   * @param key the PublicKey used to carry out the verification.
   * @param sigProvider the signature provider.
   * @throws NoSuchAlgorithmException on unsupported signature algorithms.
   * @throws InvalidKeyException on incorrect key.
   * @throws SignatureException on signature errors.
   * @throws CertificateException on encoding errors.
   * @throws UnsupportedOperationException if the method is not supported
   */
  public void verify(PublicKey key, Provider sigProvider);
}

/**
 * Abstract class for X.509 v1 certificates.
 */
public class X509Certificate extends Certificate {

  /**
   * Instantiates an X509Certificate object, and initializes it with the data read from the input stream `inStream`.
   * @param inStream an input stream with the data to be read to initialize the certificate.
   * @return an X509Certificate object initialized with the data from the input stream.
   * @throws CertificateException if a class initialization or certificate parsing error occurs.
   */
  public static X509Certificate getInstance(InputStream inStream);

  /**
   * Instantiates an X509Certificate object, and initializes it with the specified byte array.
   * @param certData a byte array containing the DER-encoded certificate.
   * @return an X509Certificate object initialized with the data from `certData`.
   * @throws CertificateException if a class initialization or certificate parsing error occurs.
   */
  public static X509Certificate getInstance(byte[] certData);

  /**
   * Checks that the certificate is currently valid.
   * @throws CertificateExpiredException if the certificate has expired.
   * @throws CertificateNotYetValidException if the certificate is not yet valid.
   */
  public void checkValidity();

  /**
   * Checks that the specified date is within the certificate's validity period.
   * @param date the Date to check against to see if this certificate is valid at that date/time.
   * @throws CertificateExpiredException if the certificate has expired with respect to the `date` supplied.
   * @throws CertificateNotYetValidException if the certificate is not yet valid with respect to the `date` supplied.
   */
  public void checkValidity(Date date);

  /**
   * Gets the `version` (version number) value from the certificate.
   * @return the version number from the ASN.1 encoding, i.e. 0, 1 or 2.
   */
  public int getVersion();

  /**
   * Gets the `serialNumber` value from the certificate.
   * @return the serial number.
   */
  public BigInteger getSerialNumber();

  /**
   * Gets the `issuer` (issuer distinguished name) value from the certificate.
   * @return a Principal whose name is the issuer distinguished name.
   */
  public Principal getIssuerDN();

  /**
   * Gets the `subject` (subject distinguished name) value from the certificate.
   * @return a Principal whose name is the subject name.
   */
  public Principal getSubjectDN();

  /**
   * Gets the `notBefore` date from the validity period of the certificate.
   * @return the start date of the validity period.
   */
  public Date getNotBefore();

  /**
   * Gets the `notAfter` date from the validity period of the certificate.
   * @return the end date of the validity period.
   */
  public Date getNotAfter();

  /**
   * Gets the signature algorithm name for the certificate signature algorithm.
   * @return the signature algorithm name.
   */
  public String getSigAlgName();

  /**
   * Gets the signature algorithm OID string from the certificate.
   * @return the signature algorithm OID string.
   */
  public String getSigAlgOID();

  /**
   * Gets the DER-encoded signature algorithm parameters from this certificate's signature algorithm.
   * @return the DER-encoded signature algorithm parameters, or null if no parameters are present.
   */
  public byte[] getSigAlgParams();
}
