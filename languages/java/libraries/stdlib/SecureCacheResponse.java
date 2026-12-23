import java.net.SecureCacheResponse;

/**
 * Represents a cache response originally retrieved through secure means, such as TLS.
 */
public class SecureCacheResponse extends CacheResponse {

  /**
   * Returns the cipher suite in use on the original connection that retrieved the network resource.
   * @return a string representing the cipher suite
   */
  public String getCipherSuite();

  /**
   * Returns the certificate chain that were sent to the server during handshaking of the original connection that retrieved the network resource.
   * @return an immutable List of Certificate representing the certificate chain that was sent to the server. If no certificate chain was sent, null will be returned.
   */
  public List<Certificate> getLocalCertificateChain();

  /**
   * Returns the server's certificate chain, which was established as part of defining the session in the original connection that retrieved the network resource, from cache.
   * @return an immutable List of Certificate representing the server's certificate chain.
   * @throws SSLPeerUnverifiedException if the peer is not verified.
   */
  public List<Certificate> getServerCertificateChain();

  /**
   * Returns the server's principal which was established as part of defining the session during the original connection that retrieved the network resource.
   * @return the server's principal. Returns an X500Principal of the end-entity certificate for X509-based cipher suites, and KerberosPrincipal for Kerberos cipher suites.
   * @throws SSLPeerUnverifiedException if the peer was not verified.
   */
  public Principal getPeerPrincipal();

  /**
   * Returns the principal that was sent to the server during handshaking in the original connection that retrieved the network resource.
   * @return the principal sent to the server. Returns an X500Principal of the end-entity certificate for X509-based cipher suites, and KerberosPrincipal for Kerberos cipher suites. If no principal was sent, then null is returned.
   */
  public Principal getLocalPrincipal();

  /**
   * Returns an `Optional` containing the `SSLSession` in use on the original connection that retrieved the network resource.
   * @return an `Optional` containing the `SSLSession` in use on the original connection
   */
  public Optional<SSLSession> getSSLSession();
}
