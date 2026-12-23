import javax.net.ssl.HttpsURLConnection;

/**
 * `HttpsURLConnection` extends `HttpURLConnection` with support for https-specific features.
 */
public class HttpsURLConnection extends HttpURLConnection {

  /**
   * Returns the cipher suite in use on this connection.
   * @return the cipher suite
   * @throws IllegalStateException if this method is called before the connection has been established.
   */
  public String getCipherSuite();

  /**
   * Returns the certificate(s) that were sent to the server during handshaking.
   * @return an ordered array of certificates, with the client's own certificate first followed by any certificate authorities. If no certificates were sent, then null is returned.
   * @throws IllegalStateException if this method is called before the connection has been established.
   */
  public Certificate[] getLocalCertificates();

  /**
   * Returns the server's certificate chain which was established as part of defining the session.
   * @return an ordered array of server certificates, with the peer's own certificate first followed by any certificate authorities.
   * @throws SSLPeerUnverifiedException if the peer is not verified.
   * @throws IllegalStateException if this method is called before the connection has been established.
   */
  public Certificate[] getServerCertificates();

  /**
   * Returns the server's principal which was established as part of defining the session.
   * @return the server's principal. Returns an X500Principal of the end-entity certificate for X509-based cipher suites, and KerberosPrincipal for Kerberos cipher suites.
   * @throws SSLPeerUnverifiedException if the peer was not verified
   * @throws IllegalStateException if this method is called before the connection has been established.
   */
  public Principal getPeerPrincipal();

  /**
   * Returns the principal that was sent to the server during handshaking.
   * @return the principal sent to the server. Returns an X500Principal of the end-entity certificate for X509-based cipher suites, and KerberosPrincipal for Kerberos cipher suites. If no principal was sent, then null is returned.
   * @throws IllegalStateException if this method is called before the connection has been established.
   */
  public Principal getLocalPrincipal();

  /**
   * Sets the default `HostnameVerifier` inherited by a new instance of this class.
   * @param v the default host name verifier
   * @throws IllegalArgumentException if the `HostnameVerifier` parameter is null.
   */
  public static void setDefaultHostnameVerifier(HostnameVerifier v);

  /**
   * Gets the default `HostnameVerifier` that is inherited by new instances of this class.
   * @return the default host name verifier
   */
  public static HostnameVerifier getDefaultHostnameVerifier();

  /**
   * Sets the `HostnameVerifier` for this instance.
   * @param v the host name verifier
   * @throws IllegalArgumentException if the `HostnameVerifier` parameter is null.
   */
  public void setHostnameVerifier(HostnameVerifier v);

  /**
   * Gets the `HostnameVerifier` in place on this instance.
   * @return the host name verifier
   */
  public HostnameVerifier getHostnameVerifier();

  /**
   * Sets the default `SSLSocketFactory` inherited by new instances of this class.
   * @param sf the default SSL socket factory
   * @throws IllegalArgumentException if the SSLSocketFactory parameter is null.
   */
  public static void setDefaultSSLSocketFactory(SSLSocketFactory sf);

  /**
   * Gets the default static `SSLSocketFactory` that is inherited by new instances of this class.
   * @return the default `SSLSocketFactory`
   */
  public static SSLSocketFactory getDefaultSSLSocketFactory();

  /**
   * Sets the `SSLSocketFactory` to be used when this instance creates sockets for secure https URL connections.
   * @param sf the SSL socket factory
   * @throws IllegalArgumentException if the `SSLSocketFactory` parameter is null.
   */
  public void setSSLSocketFactory(SSLSocketFactory sf);

  /**
   * Gets the SSL socket factory to be used when creating sockets for secure https URL connections.
   * @return the `SSLSocketFactory`
   */
  public SSLSocketFactory getSSLSocketFactory();

  /**
   * Returns an `Optional` containing the `SSLSession` in use on this connection.
   * @return an `Optional` containing the `SSLSession` in use on this connection.
   * @throws IllegalStateException if this method is called before the connection has been established
   */
  public Optional<SSLSession> getSSLSession();
}
