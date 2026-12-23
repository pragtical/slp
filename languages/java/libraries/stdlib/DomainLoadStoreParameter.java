import java.security.DomainLoadStoreParameter;

/**
 * Configuration data that specifies the keystores in a keystore domain.
 */
public class DomainLoadStoreParameter extends LoadStoreParameter {

  /**
   * Constructs a `DomainLoadStoreParameter` for a keystore domain with the parameters used to protect keystore data.
   * @param configuration identifier for the domain configuration data. The name of the target domain should be specified in the `java.net.URI` fragment component when it is necessary to distinguish between several domain configurations at the same location.
   * @throws NullPointerException if `configuration` or `protectionParams` is `null`
   */
  public DomainLoadStoreParameter(URI configuration, Map<String, ProtectionParameter> protectionParams);

  /**
   * Gets the identifier for the domain configuration data.
   * @return the identifier for the configuration data
   */
  public URI getConfiguration();

  /**
   * Gets the keystore protection parameters for keystores in this domain.
   * @return an unmodifiable map of keystore names to protection parameters
   */
  public Map<String, ProtectionParameter> getProtectionParams();

  /**
   * Gets the keystore protection parameters for this domain.
   * @return always returns `null`
   */
  public KeyStore.ProtectionParameter getProtectionParameter();
}
