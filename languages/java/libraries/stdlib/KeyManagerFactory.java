import javax.net.ssl.KeyManagerFactory;

/**
 * This class acts as a factory for key managers based on a source of key material.
 */
public class KeyManagerFactory {

  /**
   * Obtains the default KeyManagerFactory algorithm name.
   * @return the default algorithm name as specified by the `ssl.KeyManagerFactory.algorithm` security property, or an implementation-specific default if no such property exists.
   */
  public static String getDefaultAlgorithm();

  /**
   * Returns the algorithm name of this `KeyManagerFactory` object.
   * @return the algorithm name of this `KeyManagerFactory` object.
   */
  public String getAlgorithm();

  /**
   * Returns a `KeyManagerFactory` object that acts as a factory for key managers.
   * @param algorithm the standard name of the requested algorithm. See the KeyManagerFactory section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @return the new `KeyManagerFactory` object
   * @throws NoSuchAlgorithmException if no `Provider` supports a `KeyManagerFactorySpi` implementation for the specified algorithm
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static KeyManagerFactory getInstance(String algorithm);

  /**
   * Returns a `KeyManagerFactory` object that acts as a factory for key managers.
   * @param algorithm the standard name of the requested algorithm. See the KeyManagerFactory section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @param provider the name of the provider.
   * @return the new `KeyManagerFactory` object
   * @throws IllegalArgumentException if the provider name is `null` or empty
   * @throws NoSuchAlgorithmException if a `KeyManagerFactorySpi` implementation for the specified algorithm is not available from the specified provider
   * @throws NoSuchProviderException if the specified provider is not registered in the security provider list
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static KeyManagerFactory getInstance(String algorithm, String provider);

  /**
   * Returns a `KeyManagerFactory` object that acts as a factory for key managers.
   * @param algorithm the standard name of the requested algorithm. See the KeyManagerFactory section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @param provider an instance of the provider.
   * @return the new `KeyManagerFactory` object
   * @throws IllegalArgumentException if provider is `null`
   * @throws NoSuchAlgorithmException if a `@KeyManagerFactorySpi` implementation for the specified algorithm is not available from the specified Provider object
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static KeyManagerFactory getInstance(String algorithm, Provider provider);

  /**
   * Returns the provider of this `KeyManagerFactory` object.
   * @return the provider of this `KeyManagerFactory` object
   */
  public Provider getProvider();

  /**
   * Initializes this factory with a source of key material.
   * @param ks the key store or null
   * @param password the password for recovering keys in the KeyStore
   * @throws KeyStoreException if this operation fails
   * @throws NoSuchAlgorithmException if the specified algorithm is not available from the specified provider.
   * @throws UnrecoverableKeyException if the key cannot be recovered (e.g. the given password is wrong).
   */
  public void init(KeyStore ks, char[] password);

  /**
   * Initializes this factory with a source of provider-specific key material.
   * @param spec an implementation of a provider-specific parameter specification
   * @throws InvalidAlgorithmParameterException if an error is encountered
   */
  public void init(ManagerFactoryParameters spec);

  /**
   * Returns one key manager for each type of key material.
   * @return the key managers
   * @throws IllegalStateException if the KeyManagerFactory is not initialized
   */
  public KeyManager[] getKeyManagers();
}
