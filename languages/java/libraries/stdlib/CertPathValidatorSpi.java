import java.security.cert.CertPathValidatorSpi;

/**
 * The Service Provider Interface (SPI) for the `CertPathValidator` class.
 */
public class CertPathValidatorSpi {

  /**
   * Validates the specified certification path using the specified algorithm parameter set.
   * @param certPath the `CertPath` to be validated
   * @param params the algorithm parameters
   * @return the result of the validation algorithm
   * @throws CertPathValidatorException if the `CertPath` does not validate
   * @throws InvalidAlgorithmParameterException if the specified parameters or the type of the specified `CertPath` are inappropriate for this `CertPathValidator`
   */
  public CertPathValidatorResult engineValidate(CertPath certPath, CertPathParameters params);

  /**
   * Returns a `CertPathChecker` that this implementation uses to check the revocation status of certificates.
   * @return a `CertPathChecker` that this implementation uses to check the revocation status of certificates
   * @throws UnsupportedOperationException if this method is not supported
   */
  public CertPathChecker engineGetRevocationChecker();
}
