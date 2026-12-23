import java.net.ProxySelector;

/**
 * Selects the proxy server to use, if any, when connecting to the network resource referenced by a URL.
 */
public class ProxySelector {

  /**
   * Gets the system-wide proxy selector.
   * @return the system-wide `ProxySelector`
   */
  public static ProxySelector getDefault();

  /**
   * Sets (or unsets) the system-wide proxy selector.
   * @param ps The HTTP proxy selector, or `null` to unset the proxy selector.
   */
  public static void setDefault(ProxySelector ps);

  /**
   * Selects all the applicable proxies based on the protocol to access the resource with and a destination address to access the resource at.
   * @param uri The URI that a connection is required to
   * @return a List of Proxies. Each element in the List is of type `Proxy`; when no proxy is available, the list will contain one element of type `Proxy` that represents a direct connection.
   * @throws IllegalArgumentException if the argument is null or if the protocol or host cannot be determined from the provided `uri`
   */
  public List<Proxy> select(URI uri);

  /**
   * Called to indicate that a connection could not be established to a proxy/socks server.
   * @param uri The URI that the proxy at sa failed to serve.
   * @param sa The socket address of the proxy/SOCKS server
   * @param ioe The I/O exception thrown when the connect failed.
   * @throws IllegalArgumentException if either argument is null
   */
  public void connectFailed(URI uri, SocketAddress sa, IOException ioe);

  /**
   * Returns a ProxySelector which uses the given proxy address for all HTTP and HTTPS requests.
   * @param proxyAddress The address of the proxy
   * @return a ProxySelector
   */
  public static ProxySelector of(InetSocketAddress proxyAddress);
}
