import javax.crypto.SecretKeyFactory;

/**
 * This class represents a factory for secret keys.
 */
public class SecretKeyFactory {

  /**
   * Returns a `SecretKeyFactory` object that converts secret keys of the specified algorithm.
   * @param algorithm the standard name of the requested secret key algorithm. See the SecretKeyFactory section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @return the new `SecretKeyFactory` object
   * @throws NoSuchAlgorithmException if no `Provider` supports a `SecretKeyFactorySpi` implementation for the specified algorithm
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static SecretKeyFactory getInstance(String algorithm);

  /**
   * Returns a `SecretKeyFactory` object that converts secret keys of the specified algorithm.
   * @param algorithm the standard name of the requested secret key algorithm. See the SecretKeyFactory section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @param provider the name of the provider.
   * @return the new `SecretKeyFactory` object
   * @throws IllegalArgumentException if the `provider` is `null` or empty
   * @throws NoSuchAlgorithmException if a `SecretKeyFactorySpi` implementation for the specified algorithm is not available from the specified provider
   * @throws NoSuchProviderException if the specified provider is not registered in the security provider list
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static SecretKeyFactory getInstance(String algorithm, String provider);

  /**
   * Returns a `SecretKeyFactory` object that converts secret keys of the specified algorithm.
   * @param algorithm the standard name of the requested secret key algorithm. See the SecretKeyFactory section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @param provider the provider.
   * @return the new `SecretKeyFactory` object
   * @throws IllegalArgumentException if the `provider` is `null`
   * @throws NoSuchAlgorithmException if a `SecretKeyFactorySpi` implementation for the specified algorithm is not available from the specified `Provider` object
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static SecretKeyFactory getInstance(String algorithm, Provider provider);

  /**
   * Returns the provider of this `SecretKeyFactory` object.
   * @return the provider of this `SecretKeyFactory` object
   */
  public Provider getProvider();

  /**
   * Returns the algorithm name of this `SecretKeyFactory` object.
   * @return the algorithm name of this `SecretKeyFactory` object.
   */
  public String getAlgorithm();

  /**
   * Generates a `SecretKey` object from the provided key specification (key material).
   * @param keySpec the specification (key material) of the secret key
   * @return the secret key
   * @throws InvalidKeySpecException if the given key specification is inappropriate for this secret key factory to produce a secret key.
   */
  public SecretKey generateSecret(KeySpec keySpec);

  /**
   * Returns a specification (key material) of the given key object in the requested format.
   * @param key the key
   * @param keySpec the requested format in which the key material shall be returned
   * @return the underlying key specification (key material) in the requested format
   */
  public KeySpec getKeySpec(SecretKey key, Class<?> keySpec);

  /**
   * Translates a key object, whose provider may be unknown or potentially untrusted, into a corresponding key object of this secret key factory.
   * @param key the key whose provider is unknown or untrusted
   * @return the translated key
   * @throws InvalidKeyException if the given key cannot be processed by this secret key factory.
   */
  public SecretKey translateKey(SecretKey key);
}
