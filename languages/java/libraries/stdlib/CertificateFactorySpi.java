import java.security.cert.CertificateFactorySpi;

/**
 * This class defines the Service Provider Interface (SPI) for the `CertificateFactory` class.
 */
public class CertificateFactorySpi {

  /**
   * Generates a certificate object and initializes it with the data read from the input stream `inStream`.
   * @param inStream an input stream with the certificate data.
   * @return a certificate object initialized with the data from the input stream.
   * @throws CertificateException on parsing errors.
   */
  public Certificate engineGenerateCertificate(InputStream inStream);

  /**
   * Generates a `CertPath` object and initializes it with the data read from the `InputStream` inStream.
   * @param inStream an `InputStream` containing the data
   * @return a `CertPath` initialized with the data from the `InputStream`
   * @throws CertificateException if an exception occurs while decoding
   * @throws UnsupportedOperationException if the method is not supported
   */
  public CertPath engineGenerateCertPath(InputStream inStream);

  /**
   * Generates a `CertPath` object and initializes it with the data read from the `InputStream` inStream.
   * @param inStream an `InputStream` containing the data
   * @param encoding the encoding used for the data
   * @return a `CertPath` initialized with the data from the `InputStream`
   * @throws CertificateException if an exception occurs while decoding or the encoding requested is not supported
   * @throws UnsupportedOperationException if the method is not supported
   */
  public CertPath engineGenerateCertPath(InputStream inStream, String encoding);

  /**
   * Generates a `CertPath` object and initializes it with a `List` of `Certificate`s.
   * @param certificates a `List` of `Certificate`s
   * @return a `CertPath` initialized with the supplied list of certificates
   * @throws CertificateException if an exception occurs
   * @throws UnsupportedOperationException if the method is not supported
   */
  public CertPath engineGenerateCertPath(List<? extends Certificate> certificates);

  /**
   * Returns an iteration of the `CertPath` encodings supported by this certificate factory, with the default encoding first.
   * @return an `Iterator` over the names of the supported `CertPath` encodings (as `String`s)
   * @throws UnsupportedOperationException if the method is not supported
   */
  public Iterator<String> engineGetCertPathEncodings();

  /**
   * Returns a (possibly empty) collection view of the certificates read from the given input stream `inStream`.
   * @param inStream the input stream with the certificates.
   * @return a (possibly empty) collection view of java.security.cert.Certificate objects initialized with the data from the input stream.
   * @throws CertificateException on parsing errors.
   */
  public Collection<? extends Certificate> engineGenerateCertificates(InputStream inStream);

  /**
   * Generates a certificate revocation list (CRL) object and initializes it with the data read from the input stream `inStream`.
   * @param inStream an input stream with the CRL data.
   * @return a CRL object initialized with the data from the input stream.
   * @throws CRLException on parsing errors.
   */
  public CRL engineGenerateCRL(InputStream inStream);

  /**
   * Returns a (possibly empty) collection view of the CRLs read from the given input stream `inStream`.
   * @param inStream the input stream with the CRLs.
   * @return a (possibly empty) collection view of java.security.cert.CRL objects initialized with the data from the input stream.
   * @throws CRLException on parsing errors.
   */
  public Collection<? extends CRL> engineGenerateCRLs(InputStream inStream);
}
