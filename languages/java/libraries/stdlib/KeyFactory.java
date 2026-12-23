import java.security.KeyFactory;

/**
 * Key factories are used to convert <I>keys</I> (opaque cryptographic keys of type `Key`) into <I>key specifications</I> (transparent representations of the underlying key material), and vice versa.
 */
public class KeyFactory {

  /**
   * Returns a `KeyFactory` object that converts public/private keys of the specified algorithm.
   * @param algorithm the name of the requested key algorithm. See the KeyFactory section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @return the new `KeyFactory` object
   * @throws NoSuchAlgorithmException if no `Provider` supports a `KeyFactorySpi` implementation for the specified algorithm
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static KeyFactory getInstance(String algorithm);

  /**
   * Returns a `KeyFactory` object that converts public/private keys of the specified algorithm.
   * @param algorithm the name of the requested key algorithm. See the KeyFactory section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @param provider the name of the provider.
   * @return the new `KeyFactory` object
   * @throws IllegalArgumentException if the provider name is `null` or empty
   * @throws NoSuchAlgorithmException if a `KeyFactorySpi` implementation for the specified algorithm is not available from the specified provider
   * @throws NoSuchProviderException if the specified provider is not registered in the security provider list
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static KeyFactory getInstance(String algorithm, String provider);

  /**
   * Returns a `KeyFactory` object that converts public/private keys of the specified algorithm.
   * @param algorithm the name of the requested key algorithm. See the KeyFactory section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @param provider the provider.
   * @return the new `KeyFactory` object
   * @throws IllegalArgumentException if the specified provider is `null`
   * @throws NoSuchAlgorithmException if a `KeyFactorySpi` implementation for the specified algorithm is not available from the specified `Provider` object
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static KeyFactory getInstance(String algorithm, Provider provider);

  /**
   * Returns the provider of this key factory object.
   * @return the provider of this key factory object
   */
  public Provider getProvider();

  /**
   * Gets the name of the algorithm associated with this `KeyFactory`.
   * @return the name of the algorithm associated with this `KeyFactory`
   */
  public String getAlgorithm();

  /**
   * Generates a public key object from the provided key specification (key material).
   * @param keySpec the specification (key material) of the public key.
   * @return the public key.
   * @throws InvalidKeySpecException if the given key specification is inappropriate for this key factory to produce a public key.
   */
  public PublicKey generatePublic(KeySpec keySpec);

  /**
   * Generates a private key object from the provided key specification (key material).
   * @param keySpec the specification (key material) of the private key.
   * @return the private key.
   * @throws InvalidKeySpecException if the given key specification is inappropriate for this key factory to produce a private key.
   */
  public PrivateKey generatePrivate(KeySpec keySpec);

  /**
   * Returns a specification (key material) of the given key object.
   * @param key the key.
   * @param keySpec the specification class in which the key material should be returned.
   * @return the underlying key specification (key material) in an instance of the requested specification class.
   * @throws InvalidKeySpecException if the requested key specification is inappropriate for the given key, or the given key cannot be processed (e.g., the given key has an unrecognized algorithm or format).
   */
  public T getKeySpec(Key key, Class<T> keySpec);

  /**
   * Translates a key object, whose provider may be unknown or potentially untrusted, into a corresponding key object of this key factory.
   * @param key the key whose provider is unknown or untrusted.
   * @return the translated key.
   * @throws InvalidKeyException if the given key cannot be processed by this key factory.
   */
  public Key translateKey(Key key);
}
