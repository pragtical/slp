import java.security.cert.CertPathBuilderSpi;

/**
 * The Service Provider Interface (SPI) for the `CertPathBuilder` class.
 */
public class CertPathBuilderSpi {

  /**
   * Attempts to build a certification path using the specified algorithm parameter set.
   * @param params the algorithm parameters
   * @return the result of the build algorithm
   * @throws CertPathBuilderException if the builder is unable to construct a certification path that satisfies the specified parameters
   * @throws InvalidAlgorithmParameterException if the specified parameters are inappropriate for this `CertPathBuilder`
   */
  public CertPathBuilderResult engineBuild(CertPathParameters params);

  /**
   * Returns a `CertPathChecker` that this implementation uses to check the revocation status of certificates.
   * @return a `CertPathChecker` that this implementation uses to check the revocation status of certificates
   * @throws UnsupportedOperationException if this method is not supported
   */
  public CertPathChecker engineGetRevocationChecker();
}
