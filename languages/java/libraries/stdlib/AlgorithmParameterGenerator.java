import java.security.AlgorithmParameterGenerator;

/**
 * The `AlgorithmParameterGenerator` class is used to generate a set of parameters to be used with a certain algorithm.
 */
public class AlgorithmParameterGenerator {

  /**
   * Returns the standard name of the algorithm this parameter generator is associated with.
   * @return the string name of the algorithm.
   */
  public String getAlgorithm();

  /**
   * Returns an `AlgorithmParameterGenerator` object for generating a set of parameters to be used with the specified algorithm.
   * @param algorithm the name of the algorithm this parameter generator is associated with. See the AlgorithmParameterGenerator section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @return the new `AlgorithmParameterGenerator` object
   * @throws NoSuchAlgorithmException if no `Provider` supports an `AlgorithmParameterGeneratorSpi` implementation for the specified algorithm
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static AlgorithmParameterGenerator getInstance(String algorithm);

  /**
   * Returns an `AlgorithmParameterGenerator` object for generating a set of parameters to be used with the specified algorithm.
   * @param algorithm the name of the algorithm this parameter generator is associated with. See the AlgorithmParameterGenerator section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @param provider the string name of the `Provider`.
   * @return the new `AlgorithmParameterGenerator` object
   * @throws IllegalArgumentException if the provider name is `null` or empty
   * @throws NoSuchAlgorithmException if an `AlgorithmParameterGeneratorSpi` implementation for the specified algorithm is not available from the specified provider
   * @throws NoSuchProviderException if the specified provider is not registered in the security provider list
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static AlgorithmParameterGenerator getInstance(String algorithm, String provider);

  /**
   * Returns an `AlgorithmParameterGenerator` object for generating a set of parameters to be used with the specified algorithm.
   * @param algorithm the string name of the algorithm this parameter generator is associated with. See the AlgorithmParameterGenerator section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @param provider the `Provider` object.
   * @return the new `AlgorithmParameterGenerator` object
   * @throws IllegalArgumentException if the specified provider is `null`
   * @throws NoSuchAlgorithmException if an `AlgorithmParameterGeneratorSpi` implementation for the specified algorithm is not available from the specified `Provider` object
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static AlgorithmParameterGenerator getInstance(String algorithm, Provider provider);

  /**
   * Returns the provider of this algorithm parameter generator object.
   * @return the provider of this algorithm parameter generator object
   */
  public Provider getProvider();

  /**
   * Initializes this parameter generator for a certain size.
   * @param size the size (number of bits).
   */
  public void init(int size);

  /**
   * Initializes this parameter generator for a certain size and source of randomness.
   * @param size the size (number of bits).
   * @param random the source of randomness.
   */
  public void init(int size, SecureRandom random);

  /**
   * Initializes this parameter generator with a set of algorithm-specific parameter generation values.
   * @param genParamSpec the set of algorithm-specific parameter generation values.
   * @throws InvalidAlgorithmParameterException if the given parameter generation values are inappropriate for this parameter generator.
   */
  public void init(AlgorithmParameterSpec genParamSpec);

  /**
   * Initializes this parameter generator with a set of algorithm-specific parameter generation values.
   * @param genParamSpec the set of algorithm-specific parameter generation values.
   * @param random the source of randomness.
   * @throws InvalidAlgorithmParameterException if the given parameter generation values are inappropriate for this parameter generator.
   */
  public void init(AlgorithmParameterSpec genParamSpec, SecureRandom random);

  /**
   * Generates the parameters.
   * @return the new `AlgorithmParameters` object.
   */
  public AlgorithmParameters generateParameters();
}
