import javax.net.ssl.SSLServerSocketFactory;

/**
 * `SSLServerSocketFactory`s create `SSLServerSocket`s.
 */
public class SSLServerSocketFactory extends ServerSocketFactory {

  /**
   * Returns the default SSL server socket factory.
   * @return the default `ServerSocketFactory`
   */
  public static ServerSocketFactory getDefault();

  /**
   * Returns the list of cipher suites which are enabled by default.
   * @return array of the cipher suites enabled by default
   */
  public String[] getDefaultCipherSuites();

  /**
   * Returns the names of the cipher suites which could be enabled for use on an SSL connection created by this factory.
   * @return an array of cipher suite names
   */
  public String[] getSupportedCipherSuites();
}
