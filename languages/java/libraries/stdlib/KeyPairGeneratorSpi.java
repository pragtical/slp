import java.security.KeyPairGeneratorSpi;

/**
 * This class defines the Service Provider Interface (SPI) for the `KeyPairGenerator` class, which is used to generate pairs of public and private keys.
 */
public class KeyPairGeneratorSpi {

  /**
   * Initializes the key pair generator for a certain keysize, using the default parameter set.
   * @param keysize the keysize. This is an algorithm-specific metric, such as modulus length, specified in number of bits.
   * @param random the source of randomness for this generator.
   * @throws InvalidParameterException if the `keysize` is not supported by this `KeyPairGeneratorSpi` object.
   */
  public void initialize(int keysize, SecureRandom random);

  /**
   * Initializes the key pair generator using the specified parameter set and user-provided source of randomness.
   * @param params the parameter set used to generate the keys.
   * @param random the source of randomness for this generator.
   * @throws InvalidAlgorithmParameterException if the given parameters are inappropriate for this key pair generator.
   */
  public void initialize(AlgorithmParameterSpec params, SecureRandom random);

  /**
   * Generates a key pair.
   * @return the newly generated `KeyPair`
   */
  public KeyPair generateKeyPair();
}
