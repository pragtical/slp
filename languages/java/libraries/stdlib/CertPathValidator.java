import java.security.cert.CertPathValidator;

/**
 * A class for validating certification paths (also known as certificate chains).
 */
public class CertPathValidator {

  /**
   * Returns a `CertPathValidator` object that implements the specified algorithm.
   * @param algorithm the name of the requested `CertPathValidator` algorithm. See the CertPathValidator section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @return a `CertPathValidator` object that implements the specified algorithm
   * @throws NoSuchAlgorithmException if no `Provider` supports a `CertPathValidatorSpi` implementation for the specified algorithm
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static CertPathValidator getInstance(String algorithm);

  /**
   * Returns a `CertPathValidator` object that implements the specified algorithm.
   * @param algorithm the name of the requested `CertPathValidator` algorithm. See the CertPathValidator section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @param provider the name of the provider.
   * @return a `CertPathValidator` object that implements the specified algorithm
   * @throws IllegalArgumentException if the `provider` is `null` or empty
   * @throws NoSuchAlgorithmException if a `CertPathValidatorSpi` implementation for the specified algorithm is not available from the specified provider
   * @throws NoSuchProviderException if the specified provider is not registered in the security provider list
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static CertPathValidator getInstance(String algorithm, String provider);

  /**
   * Returns a `CertPathValidator` object that implements the specified algorithm.
   * @param algorithm the name of the requested `CertPathValidator` algorithm. See the CertPathValidator section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @param provider the provider.
   * @return a `CertPathValidator` object that implements the specified algorithm
   * @throws IllegalArgumentException if the `provider` is `null`
   * @throws NoSuchAlgorithmException if a `CertPathValidatorSpi` implementation for the specified algorithm is not available from the specified Provider object
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static CertPathValidator getInstance(String algorithm, Provider provider);

  /**
   * Returns the `Provider` of this `CertPathValidator`.
   * @return the `Provider` of this `CertPathValidator`
   */
  public Provider getProvider();

  /**
   * Returns the algorithm name of this `CertPathValidator`.
   * @return the algorithm name of this `CertPathValidator`
   */
  public String getAlgorithm();

  /**
   * Validates the specified certification path using the specified algorithm parameter set.
   * @param certPath the `CertPath` to be validated
   * @param params the algorithm parameters
   * @return the result of the validation algorithm
   * @throws CertPathValidatorException if the `CertPath` does not validate
   * @throws InvalidAlgorithmParameterException if the specified parameters or the type of the specified `CertPath` are inappropriate for this `CertPathValidator`
   */
  public CertPathValidatorResult validate(CertPath certPath, CertPathParameters params);

  /**
   * Returns the default `CertPathValidator` type as specified by the `certpathvalidator.type` security property, or the string `"PKIX"` if no such property exists.
   * @return the default `CertPathValidator` type as specified by the `certpathvalidator.type` security property, or the string `"PKIX"` if no such property exists.
   */
  public static String getDefaultType();

  /**
   * Returns a `CertPathChecker` that the encapsulated `CertPathValidatorSpi` implementation uses to check the revocation status of certificates.
   * @return a `CertPathChecker`
   * @throws UnsupportedOperationException if the service provider does not support this method
   */
  public CertPathChecker getRevocationChecker();
}
