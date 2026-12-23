import java.security.cert.CertPathBuilder;

/**
 * A class for building certification paths (also known as certificate chains).
 */
public class CertPathBuilder {

  /**
   * Returns a `CertPathBuilder` object that implements the specified algorithm.
   * @param algorithm the name of the requested `CertPathBuilder` algorithm. See the CertPathBuilder section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @return a `CertPathBuilder` object that implements the specified algorithm
   * @throws NoSuchAlgorithmException if no `Provider` supports a `CertPathBuilderSpi` implementation for the specified algorithm
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static CertPathBuilder getInstance(String algorithm);

  /**
   * Returns a `CertPathBuilder` object that implements the specified algorithm.
   * @param algorithm the name of the requested `CertPathBuilder` algorithm. See the CertPathBuilder section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @param provider the name of the provider.
   * @return a `CertPathBuilder` object that implements the specified algorithm
   * @throws IllegalArgumentException if the `provider` is `null` or empty
   * @throws NoSuchAlgorithmException if a `CertPathBuilderSpi` implementation for the specified algorithm is not available from the specified provider
   * @throws NoSuchProviderException if the specified provider is not registered in the security provider list
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static CertPathBuilder getInstance(String algorithm, String provider);

  /**
   * Returns a `CertPathBuilder` object that implements the specified algorithm.
   * @param algorithm the name of the requested `CertPathBuilder` algorithm. See the CertPathBuilder section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @param provider the provider.
   * @return a `CertPathBuilder` object that implements the specified algorithm
   * @throws IllegalArgumentException if the `provider` is `null`
   * @throws NoSuchAlgorithmException if a `CertPathBuilderSpi` implementation for the specified algorithm is not available from the specified `Provider` object
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static CertPathBuilder getInstance(String algorithm, Provider provider);

  /**
   * Returns the provider of this `CertPathBuilder`.
   * @return the provider of this `CertPathBuilder`
   */
  public Provider getProvider();

  /**
   * Returns the name of the algorithm of this `CertPathBuilder`.
   * @return the name of the algorithm of this `CertPathBuilder`
   */
  public String getAlgorithm();

  /**
   * Attempts to build a certification path using the specified algorithm parameter set.
   * @param params the algorithm parameters
   * @return the result of the build algorithm
   * @throws CertPathBuilderException if the builder is unable to construct a certification path that satisfies the specified parameters
   * @throws InvalidAlgorithmParameterException if the specified parameters are inappropriate for this `CertPathBuilder`
   */
  public CertPathBuilderResult build(CertPathParameters params);

  /**
   * Returns the default `CertPathBuilder` type as specified by the `certpathbuilder.type` security property, or the string `"PKIX"` if no such property exists.
   * @return the default `CertPathBuilder` type as specified by the `certpathbuilder.type` security property, or the string `"PKIX"` if no such property exists.
   */
  public static String getDefaultType();

  /**
   * Returns a `CertPathChecker` that the encapsulated `CertPathBuilderSpi` implementation uses to check the revocation status of certificates.
   * @return a `CertPathChecker`
   * @throws UnsupportedOperationException if the service provider does not support this method
   */
  public CertPathChecker getRevocationChecker();
}
