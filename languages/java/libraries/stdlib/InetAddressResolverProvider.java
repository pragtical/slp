import java.net.spi.InetAddressResolverProvider;

/**
 * Service-provider class for `InetAddress resolvers`.
 */
public class InetAddressResolverProvider {

  /**
   * Initialize and return an `InetAddressResolver` provided by this provider.
   * @param configuration a `Configuration` instance containing platform built-in address resolution configuration.
   * @return the resolver provided by this provider
   */
  public InetAddressResolver get(Configuration configuration);

  /**
   * Returns the name of this provider, or `null` if unnamed.
   */
  public String name();
}
