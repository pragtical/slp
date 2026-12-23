import java.security.URIParameter;

/**
 * A parameter that contains a URI pointing to data intended for a PolicySpi or ConfigurationSpi implementation.
 */
public class URIParameter extends Policy, Parameters, Configuration, Parameters {

  /**
   * Constructs a `URIParameter` with the URI pointing to data intended for an SPI implementation.
   * @param uri the URI pointing to the data.
   * @throws NullPointerException if the specified URI is `null`.
   */
  public URIParameter(URI uri);

  /**
   * Returns the URI.
   * @return uri the URI.
   */
  public URI getURI();
}
