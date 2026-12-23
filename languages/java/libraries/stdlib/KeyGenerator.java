import javax.crypto.KeyGenerator;

/**
 * This class provides the functionality of a secret (symmetric) key generator.
 */
public class KeyGenerator {

  /**
   * Returns the algorithm name of this `KeyGenerator` object.
   * @return the algorithm name of this `KeyGenerator` object.
   */
  public String getAlgorithm();

  /**
   * Returns a `KeyGenerator` object that generates secret keys for the specified algorithm.
   * @param algorithm the standard name of the requested key algorithm. See the KeyGenerator section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @return the new `KeyGenerator` object
   * @throws NoSuchAlgorithmException if no `Provider` supports a `KeyGeneratorSpi` implementation for the specified algorithm
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static KeyGenerator getInstance(String algorithm);

  /**
   * Returns a `KeyGenerator` object that generates secret keys for the specified algorithm.
   * @param algorithm the standard name of the requested key algorithm. See the KeyGenerator section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @param provider the name of the provider.
   * @return the new `KeyGenerator` object
   * @throws IllegalArgumentException if the `provider` is `null` or empty
   * @throws NoSuchAlgorithmException if a `KeyGeneratorSpi` implementation for the specified algorithm is not available from the specified provider
   * @throws NoSuchProviderException if the specified provider is not registered in the security provider list
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static KeyGenerator getInstance(String algorithm, String provider);

  /**
   * Returns a `KeyGenerator` object that generates secret keys for the specified algorithm.
   * @param algorithm the standard name of the requested key algorithm. See the KeyGenerator section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @param provider the provider.
   * @return the new `KeyGenerator` object
   * @throws IllegalArgumentException if the `provider` is `null`
   * @throws NoSuchAlgorithmException if a `KeyGeneratorSpi` implementation for the specified algorithm is not available from the specified `Provider` object
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static KeyGenerator getInstance(String algorithm, Provider provider);

  /**
   * Returns the provider of this `KeyGenerator` object.
   * @return the provider of this `KeyGenerator` object
   */
  public Provider getProvider();

  /**
   * Initializes this key generator.
   * @param random the source of randomness for this generator
   */
  public void init(SecureRandom random);

  /**
   * Initializes this key generator with the specified parameter set.
   * @param params the key generation parameters
   * @throws InvalidAlgorithmParameterException if the given parameters are inappropriate for this key generator
   */
  public void init(AlgorithmParameterSpec params);

  /**
   * Initializes this key generator with the specified parameter set and a user-provided source of randomness.
   * @param params the key generation parameters
   * @param random the source of randomness for this key generator
   * @throws InvalidAlgorithmParameterException if `params` is inappropriate for this key generator
   */
  public void init(AlgorithmParameterSpec params, SecureRandom random);

  /**
   * Initializes this key generator for a certain keysize.
   * @param keysize the keysize. This is an algorithm-specific metric, specified in number of bits.
   * @throws InvalidParameterException if the keysize is wrong or not supported.
   */
  public void init(int keysize);

  /**
   * Initializes this key generator for a certain keysize, using a user-provided source of randomness.
   * @param keysize the keysize. This is an algorithm-specific metric, specified in number of bits.
   * @param random the source of randomness for this key generator
   * @throws InvalidParameterException if the keysize is wrong or not supported.
   */
  public void init(int keysize, SecureRandom random);

  /**
   * Generates a secret key.
   * @return the new key
   */
  public SecretKey generateKey();
}
