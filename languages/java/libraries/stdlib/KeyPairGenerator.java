import java.security.KeyPairGenerator;

/**
 * The `KeyPairGenerator` class is used to generate pairs of public and private keys.
 */
public class KeyPairGenerator extends KeyPairGeneratorSpi {

  /**
   * Returns the standard name of the algorithm for this key pair generator.
   * @return the standard string name of the algorithm.
   */
  public String getAlgorithm();

  /**
   * Returns a `KeyPairGenerator` object that generates public/private key pairs for the specified algorithm.
   * @param algorithm the standard string name of the algorithm. See the KeyPairGenerator section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @return the new `KeyPairGenerator` object
   * @throws NoSuchAlgorithmException if no `Provider` supports a `KeyPairGeneratorSpi` implementation for the specified algorithm
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static KeyPairGenerator getInstance(String algorithm);

  /**
   * Returns a `KeyPairGenerator` object that generates public/private key pairs for the specified algorithm.
   * @param algorithm the standard string name of the algorithm. See the KeyPairGenerator section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @param provider the string name of the provider.
   * @return the new `KeyPairGenerator` object
   * @throws IllegalArgumentException if the provider name is `null` or empty
   * @throws NoSuchAlgorithmException if a `KeyPairGeneratorSpi` implementation for the specified algorithm is not available from the specified provider
   * @throws NoSuchProviderException if the specified provider is not registered in the security provider list
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static KeyPairGenerator getInstance(String algorithm, String provider);

  /**
   * Returns a `KeyPairGenerator` object that generates public/private key pairs for the specified algorithm.
   * @param algorithm the standard string name of the algorithm. See the KeyPairGenerator section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @param provider the provider.
   * @return the new `KeyPairGenerator` object
   * @throws IllegalArgumentException if the specified provider is `null`
   * @throws NoSuchAlgorithmException if a `KeyPairGeneratorSpi` implementation for the specified algorithm is not available from the specified `Provider` object
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static KeyPairGenerator getInstance(String algorithm, Provider provider);

  /**
   * Returns the provider of this key pair generator object.
   * @return the provider of this key pair generator object
   */
  public Provider getProvider();

  /**
   * Initializes the key pair generator for a certain keysize using a default parameter set and the `SecureRandom` implementation of the highest-priority installed provider as the source of randomness.
   * @param keysize the keysize. This is an algorithm-specific metric, such as modulus length, specified in number of bits.
   * @throws InvalidParameterException if the `keysize` is not supported by this `KeyPairGenerator` object.
   */
  public void initialize(int keysize);

  /**
   * Initializes the key pair generator for a certain keysize with the given source of randomness (and a default parameter set).
   * @param keysize the keysize. This is an algorithm-specific metric, such as modulus length, specified in number of bits.
   * @param random the source of randomness.
   * @throws InvalidParameterException if the `keysize` is not supported by this `KeyPairGenerator` object.
   */
  public void initialize(int keysize, SecureRandom random);

  /**
   * Initializes the key pair generator using the specified parameter set and the `SecureRandom` implementation of the highest-priority installed provider as the source of randomness.
   * @param params the parameter set used to generate the keys.
   * @throws InvalidAlgorithmParameterException if the given parameters are inappropriate for this key pair generator.
   */
  public void initialize(AlgorithmParameterSpec params);

  /**
   * Initializes the key pair generator with the given parameter set and source of randomness.
   * @param params the parameter set used to generate the keys.
   * @param random the source of randomness.
   * @throws InvalidAlgorithmParameterException if the given parameters are inappropriate for this key pair generator.
   */
  public void initialize(AlgorithmParameterSpec params, SecureRandom random);

  /**
   * Generates a key pair.
   * @return the generated key pair
   */
  public KeyPair genKeyPair();

  /**
   * Generates a key pair.
   * @return the generated key pair
   */
  public KeyPair generateKeyPair();
}
