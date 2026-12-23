import java.security.AlgorithmParameters;

/**
 * This class is used as an opaque representation of cryptographic parameters.
 */
public class AlgorithmParameters {

  /**
   * Returns the name of the algorithm associated with this parameter object.
   * @return the algorithm name.
   */
  public String getAlgorithm();

  /**
   * Returns a parameter object for the specified algorithm.
   * @param algorithm the name of the algorithm requested. See the AlgorithmParameters section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @return the new parameter object
   * @throws NoSuchAlgorithmException if no `Provider` supports an `AlgorithmParametersSpi` implementation for the specified algorithm
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static AlgorithmParameters getInstance(String algorithm);

  /**
   * Returns a parameter object for the specified algorithm.
   * @param algorithm the name of the algorithm requested. See the AlgorithmParameters section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @param provider the name of the provider.
   * @return the new parameter object
   * @throws IllegalArgumentException if the provider name is `null` or empty
   * @throws NoSuchAlgorithmException if an `AlgorithmParametersSpi` implementation for the specified algorithm is not available from the specified provider
   * @throws NoSuchProviderException if the specified provider is not registered in the security provider list
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static AlgorithmParameters getInstance(String algorithm, String provider);

  /**
   * Returns a parameter object for the specified algorithm.
   * @param algorithm the name of the algorithm requested. See the AlgorithmParameters section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @param provider the name of the provider.
   * @return the new parameter object
   * @throws IllegalArgumentException if the provider is `null`
   * @throws NoSuchAlgorithmException if an `AlgorithmParameterGeneratorSpi` implementation for the specified algorithm is not available from the specified `Provider` object
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static AlgorithmParameters getInstance(String algorithm, Provider provider);

  /**
   * Returns the provider of this parameter object.
   * @return the provider of this parameter object
   */
  public Provider getProvider();

  /**
   * Initializes this parameter object using the parameters specified in `paramSpec`.
   * @param paramSpec the parameter specification.
   * @throws InvalidParameterSpecException if the given parameter specification is inappropriate for the initialization of this parameter object, or if this parameter object has already been initialized.
   */
  public void init(AlgorithmParameterSpec paramSpec);

  /**
   * Imports the specified parameters and decodes them according to the primary decoding format for parameters.
   * @param params the encoded parameters.
   * @throws IOException on decoding errors, or if this parameter object has already been initialized.
   */
  public void init(byte[] params);

  /**
   * Imports the parameters from `params` and decodes them according to the specified decoding scheme.
   * @param params the encoded parameters.
   * @param format the name of the decoding scheme.
   * @throws IOException on decoding errors, or if this parameter object has already been initialized.
   */
  public void init(byte[] params, String format);

  /**
   * Returns a (transparent) specification of this parameter object.
   * @param paramSpec the specification class in which the parameters should be returned.
   * @return the parameter specification.
   * @throws InvalidParameterSpecException if the requested parameter specification is inappropriate for this parameter object, or if this parameter object has not been initialized.
   */
  public T getParameterSpec(Class<T> paramSpec);

  /**
   * Returns the parameters in their primary encoding format.
   * @return the parameters encoded using their primary encoding format.
   * @throws IOException on encoding errors, or if this parameter object has not been initialized.
   */
  public byte[] getEncoded();

  /**
   * Returns the parameters encoded in the specified scheme.
   * @param format the name of the encoding format.
   * @return the parameters encoded using the specified encoding scheme.
   * @throws IOException on encoding errors, or if this parameter object has not been initialized.
   */
  public byte[] getEncoded(String format);

  /**
   * Returns a formatted string describing the parameters.
   * @return a formatted string describing the parameters, or `null` if this parameter object has not been initialized.
   */
  public String toString();
}
