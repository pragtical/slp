import javax.net.ssl.TrustManagerFactory;

/**
 * This class acts as a factory for trust managers based on a source of trust material.
 */
public class TrustManagerFactory {

  /**
   * Obtains the default TrustManagerFactory algorithm name.
   * @return the default algorithm name as specified by the `ssl.TrustManagerFactory.algorithm` security property, or an implementation-specific default if no such property exists.
   */
  public static String getDefaultAlgorithm();

  /**
   * Returns the algorithm name of this `TrustManagerFactory` object.
   * @return the algorithm name of this `TrustManagerFactory` object
   */
  public String getAlgorithm();

  /**
   * Returns a `TrustManagerFactory` object that acts as a factory for trust managers.
   * @param algorithm the standard name of the requested trust management algorithm. See the TrustManagerFactory section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @return the new `TrustManagerFactory` object
   * @throws NoSuchAlgorithmException if no `Provider` supports a `TrustManagerFactorySpi` implementation for the specified algorithm
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static TrustManagerFactory getInstance(String algorithm);

  /**
   * Returns a `TrustManagerFactory` object that acts as a factory for trust managers.
   * @param algorithm the standard name of the requested trust management algorithm. See the TrustManagerFactory section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @param provider the name of the provider.
   * @return the new `TrustManagerFactory` object
   * @throws IllegalArgumentException if the provider name is `null` or empty
   * @throws NoSuchAlgorithmException if a `TrustManagerFactorySpi` implementation for the specified algorithm is not available from the specified provider
   * @throws NoSuchProviderException if the specified provider is not registered in the security provider list
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static TrustManagerFactory getInstance(String algorithm, String provider);

  /**
   * Returns a `TrustManagerFactory` object that acts as a factory for trust managers.
   * @param algorithm the standard name of the requested trust management algorithm. See the TrustManagerFactory section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @param provider an instance of the provider.
   * @return the new `TrustManagerFactory` object
   * @throws IllegalArgumentException if the provider is `null`
   * @throws NoSuchAlgorithmException if a `TrustManagerFactorySpi` implementation for the specified algorithm is not available from the specified `Provider` object
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static TrustManagerFactory getInstance(String algorithm, Provider provider);

  /**
   * Returns the provider of this `TrustManagerFactory` object.
   * @return the provider of this `TrustManagerFactory` object
   */
  public Provider getProvider();

  /**
   * Initializes this factory with a source of certificate authorities and related trust material.
   * @param ks the key store, or null
   * @throws KeyStoreException if this operation fails
   */
  public void init(KeyStore ks);

  /**
   * Initializes this factory with a source of provider-specific trust material.
   * @param spec an implementation of a provider-specific parameter specification
   * @throws InvalidAlgorithmParameterException if an error is encountered
   */
  public void init(ManagerFactoryParameters spec);

  /**
   * Returns one trust manager for each type of trust material.
   * @throws IllegalStateException if the factory is not initialized.
   * @return the trust managers
   */
  public TrustManager[] getTrustManagers();
}
