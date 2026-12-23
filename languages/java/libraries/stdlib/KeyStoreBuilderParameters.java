import javax.net.ssl.KeyStoreBuilderParameters;

/**
 * A parameters object for X509KeyManagers that encapsulates a List of KeyStore.Builders.
 */
public class KeyStoreBuilderParameters extends ManagerFactoryParameters {

  /**
   * Construct new KeyStoreBuilderParameters from the specified `java.security.KeyStore.Builder`.
   * @param builder the Builder object
   * @throws NullPointerException if builder is null
   */
  public KeyStoreBuilderParameters(Builder builder);

  /**
   * Construct new KeyStoreBuilderParameters from a List of `java.security.KeyStore.Builder`s.
   * @param parameters the List of Builder objects
   * @throws NullPointerException if parameters is null
   * @throws IllegalArgumentException if parameters is an empty list
   */
  public KeyStoreBuilderParameters(List<Builder> parameters);

  /**
   * Return the unmodifiable List of the `java.security.KeyStore.Builder`s encapsulated by this object.
   * @return the unmodifiable List of the `java.security.KeyStore.Builder`s encapsulated by this object.
   */
  public List<Builder> getParameters();
}
