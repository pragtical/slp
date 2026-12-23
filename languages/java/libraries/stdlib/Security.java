import java.security.Security;

/**
 * This class centralizes all security properties and common security methods.
 */
public class Security {

  /**
   * Gets a specified property for an algorithm.
   * @param algName the algorithm name.
   * @param propName the name of the property to get.
   * @return the value of the specified property.
   */
  public static String getAlgorithmProperty(String algName, String propName);

  /**
   * Adds a new provider, at a specified position.
   * @param provider the provider to be added.
   * @param position the preference position that the caller would like for this provider.
   * @return the actual preference position in which the provider was added, or -1 if the provider was not added because it is already installed.
   * @throws NullPointerException if provider is `null`
   */
  public static int insertProviderAt(Provider provider, int position);

  /**
   * Adds a provider to the next position available.
   * @param provider the provider to be added.
   * @return the preference position in which the provider was added, or -1 if the provider was not added because it is already installed.
   * @throws NullPointerException if provider is `null`
   */
  public static int addProvider(Provider provider);

  /**
   * Removes the provider with the specified name.
   * @param name the name of the provider to remove.
   */
  public static void removeProvider(String name);

  /**
   * Returns an array containing all the installed providers.
   * @return an array of all the installed providers.
   */
  public static Provider[] getProviders();

  /**
   * Returns the provider installed with the specified name, if any.
   * @param name the name of the provider to get.
   * @return the provider of the specified name.
   */
  public static Provider getProvider(String name);

  /**
   * Returns an array containing all installed providers that satisfy the specified selection criterion, or `null` if no such providers have been installed.
   * @param filter the criterion for selecting providers. The filter is case-insensitive.
   * @return all the installed providers that satisfy the selection criterion, or `null` if no such providers have been installed.
   * @throws InvalidParameterException if the filter is not in the required format
   * @throws NullPointerException if filter is `null`
   */
  public static Provider[] getProviders(String filter);

  /**
   * Returns an array containing all installed providers that satisfy the specified selection criteria, or `null` if no such providers have been installed.
   * @param filter the criteria for selecting providers. The filter is case-insensitive.
   * @return all the installed providers that satisfy the selection criteria, or `null` if no such providers have been installed.
   * @throws InvalidParameterException if the filter is not in the required format
   * @throws NullPointerException if filter is `null`
   */
  public static Provider[] getProviders(Map<String, String> filter);

  /**
   * Gets a security property value.
   * @param key the key of the property being retrieved.
   * @return the value of the security property, or `null` if there is no property with that key.
   * @throws NullPointerException if key is `null`
   * @throws IllegalArgumentException if key is reserved and cannot be used as a Security property name. Reserved keys are: "include".
   */
  public static String getProperty(String key);

  /**
   * Sets a security property value.
   * @param key the name of the property to be set.
   * @param datum the value of the property to be set.
   * @throws NullPointerException if key or datum is `null`
   * @throws IllegalArgumentException if key is reserved and cannot be used as a Security property name. Reserved keys are: "include".
   */
  public static void setProperty(String key, String datum);

  /**
   * Returns a Set of `String` objects containing the names of all available algorithms or types for the specified Java cryptographic service (e.g., `Signature`, `MessageDigest`, `Cipher`, `Mac`, `KeyStore`).
   * @param serviceName the name of the Java cryptographic service (e.g., `Signature`, `MessageDigest`, `Cipher`, `Mac`, `KeyStore`). Note: this parameter is case-insensitive.
   * @return a Set of `String` objects containing the names of all available algorithms or types for the specified Java cryptographic service or an empty set if no provider supports the specified service.
   */
  public static Set<String> getAlgorithms(String serviceName);
}
