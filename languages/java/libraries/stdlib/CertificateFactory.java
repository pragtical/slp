import java.security.cert.CertificateFactory;

/**
 * This class defines the functionality of a certificate factory, which is used to generate certificate, certification path (`CertPath`) and certificate revocation list (CRL) objects from their encodings.
 */
public class CertificateFactory {

  /**
   * Returns a certificate factory object that implements the specified certificate type.
   * @param type the name of the requested certificate type. See the CertificateFactory section in the Java Security Standard Algorithm Names Specification for information about standard certificate types.
   * @return a certificate factory object for the specified type
   * @throws CertificateException if no `Provider` supports a `CertificateFactorySpi` implementation for the specified type
   * @throws NullPointerException if `type` is `null`
   */
  public static CertificateFactory getInstance(String type);

  /**
   * Returns a certificate factory object for the specified certificate type.
   * @param type the certificate type. See the CertificateFactory section in the Java Security Standard Algorithm Names Specification for information about standard certificate types.
   * @param provider the name of the provider.
   * @return a certificate factory object for the specified type
   * @throws CertificateException if a `CertificateFactorySpi` implementation for the specified algorithm is not available from the specified provider
   * @throws IllegalArgumentException if the provider name is `null` or empty
   * @throws NoSuchProviderException if the specified provider is not registered in the security provider list
   * @throws NullPointerException if `type` is `null`
   */
  public static CertificateFactory getInstance(String type, String provider);

  /**
   * Returns a certificate factory object for the specified certificate type.
   * @param type the certificate type. See the CertificateFactory section in the Java Security Standard Algorithm Names Specification for information about standard certificate types.
   * @param provider the provider.
   * @return a certificate factory object for the specified type
   * @throws CertificateException if a `CertificateFactorySpi` implementation for the specified algorithm is not available from the specified `Provider` object
   * @throws IllegalArgumentException if the `provider` is `null`
   * @throws NullPointerException if `type` is `null`
   */
  public static CertificateFactory getInstance(String type, Provider provider);

  /**
   * Returns the provider of this certificate factory.
   * @return the provider of this certificate factory.
   */
  public Provider getProvider();

  /**
   * Returns the name of the certificate type associated with this certificate factory.
   * @return the name of the certificate type associated with this certificate factory.
   */
  public String getType();

  /**
   * Generates a certificate object and initializes it with the data read from the input stream `inStream`.
   * @param inStream an input stream with the certificate data.
   * @return a certificate object initialized with the data from the input stream.
   * @throws CertificateException on parsing errors.
   */
  public Certificate generateCertificate(InputStream inStream);

  /**
   * Returns an iteration of the `CertPath` encodings supported by this certificate factory, with the default encoding first.
   * @return an `Iterator` over the names of the supported `CertPath` encodings (as `String`s)
   */
  public Iterator<String> getCertPathEncodings();

  /**
   * Generates a `CertPath` object and initializes it with the data read from the `InputStream` inStream.
   * @param inStream an `InputStream` containing the data
   * @return a `CertPath` initialized with the data from the `InputStream`
   * @throws CertificateException if an exception occurs while decoding
   */
  public CertPath generateCertPath(InputStream inStream);

  /**
   * Generates a `CertPath` object and initializes it with the data read from the `InputStream` inStream.
   * @param inStream an `InputStream` containing the data
   * @param encoding the encoding used for the data
   * @return a `CertPath` initialized with the data from the `InputStream`
   * @throws CertificateException if an exception occurs while decoding or the encoding requested is not supported
   */
  public CertPath generateCertPath(InputStream inStream, String encoding);

  /**
   * Generates a `CertPath` object and initializes it with a `List` of `Certificate`s.
   * @param certificates a `List` of `Certificate`s
   * @return a `CertPath` initialized with the supplied list of certificates
   * @throws CertificateException if an exception occurs
   */
  public CertPath generateCertPath(List<? extends Certificate> certificates);

  /**
   * Returns a (possibly empty) collection view of the certificates read from the given input stream `inStream`.
   * @param inStream the input stream with the certificates.
   * @return a (possibly empty) collection view of java.security.cert.Certificate objects initialized with the data from the input stream.
   * @throws CertificateException on parsing errors.
   */
  public Collection<? extends Certificate> generateCertificates(InputStream inStream);

  /**
   * Generates a certificate revocation list (CRL) object and initializes it with the data read from the input stream `inStream`.
   * @param inStream an input stream with the CRL data.
   * @return a CRL object initialized with the data from the input stream.
   * @throws CRLException on parsing errors.
   */
  public CRL generateCRL(InputStream inStream);

  /**
   * Returns a (possibly empty) collection view of the CRLs read from the given input stream `inStream`.
   * @param inStream the input stream with the CRLs.
   * @return a (possibly empty) collection view of java.security.cert.CRL objects initialized with the data from the input stream.
   * @throws CRLException on parsing errors.
   */
  public Collection<? extends CRL> generateCRLs(InputStream inStream);
}
