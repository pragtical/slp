import javax.net.ssl.X509TrustManager;

/**
 * Instance of this interface manage which X509 certificates may be used to authenticate the remote side of a secure socket.
 */
public interface X509TrustManager extends TrustManager {

  /**
   * Given the partial or complete certificate chain provided by the peer, build a certificate path to a trusted root and return if it can be validated and is trusted for client SSL authentication based on the authentication type.
   * @param chain the peer certificate chain
   * @param authType the authentication type based on the client certificate
   * @throws IllegalArgumentException if null or zero-length chain is passed in for the chain parameter or if null or zero-length string is passed in for the authType parameter
   * @throws CertificateException if the certificate chain is not trusted by this TrustManager.
   */
  public void checkClientTrusted(X509Certificate[] chain, String authType);

  /**
   * Given the partial or complete certificate chain provided by the peer, build a certificate path to a trusted root and return if it can be validated and is trusted for server SSL authentication based on the authentication type.
   * @param chain the peer certificate chain
   * @param authType the key exchange algorithm used
   * @throws IllegalArgumentException if null or zero-length chain is passed in for the chain parameter or if null or zero-length string is passed in for the authType parameter
   * @throws CertificateException if the certificate chain is not trusted by this TrustManager.
   */
  public void checkServerTrusted(X509Certificate[] chain, String authType);

  /**
   * Return an array of certificate authority certificates which are trusted for authenticating peers.
   * @return a non-null (possibly empty) array of acceptable CA issuer certificates.
   */
  public X509Certificate[] getAcceptedIssuers();
}
