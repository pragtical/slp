import javax.net.ssl.X509ExtendedTrustManager;

/**
 * Extensions to the `X509TrustManager` interface to support SSL/TLS/DTLS connection sensitive trust management.
 */
public class X509ExtendedTrustManager extends X509TrustManager {

  /**
   * Given the partial or complete certificate chain provided by the peer, build and validate the certificate path based on the authentication type and ssl parameters.
   * @param chain the peer certificate chain
   * @param authType the key exchange algorithm used
   * @param socket the socket used for this connection. This parameter can be null, which indicates that implementations need not check the ssl parameters
   * @throws IllegalArgumentException if null or zero-length array is passed in for the `chain` parameter or if null or zero-length string is passed in for the `authType` parameter
   * @throws CertificateException if the certificate chain is not trusted by this TrustManager
   */
  public void checkClientTrusted(X509Certificate[] chain, String authType, Socket socket);

  /**
   * Given the partial or complete certificate chain provided by the peer, build and validate the certificate path based on the authentication type and ssl parameters.
   * @param chain the peer certificate chain
   * @param authType the key exchange algorithm used
   * @param socket the socket used for this connection. This parameter can be null, which indicates that implementations need not check the ssl parameters
   * @throws IllegalArgumentException if null or zero-length array is passed in for the `chain` parameter or if null or zero-length string is passed in for the `authType` parameter
   * @throws CertificateException if the certificate chain is not trusted by this TrustManager
   */
  public void checkServerTrusted(X509Certificate[] chain, String authType, Socket socket);

  /**
   * Given the partial or complete certificate chain provided by the peer, build and validate the certificate path based on the authentication type and ssl parameters.
   * @param chain the peer certificate chain
   * @param authType the key exchange algorithm used
   * @param engine the engine used for this connection. This parameter can be null, which indicates that implementations need not check the ssl parameters
   * @throws IllegalArgumentException if null or zero-length array is passed in for the `chain` parameter or if null or zero-length string is passed in for the `authType` parameter
   * @throws CertificateException if the certificate chain is not trusted by this TrustManager
   */
  public void checkClientTrusted(X509Certificate[] chain, String authType, SSLEngine engine);

  /**
   * Given the partial or complete certificate chain provided by the peer, build and validate the certificate path based on the authentication type and ssl parameters.
   * @param chain the peer certificate chain
   * @param authType the key exchange algorithm used
   * @param engine the engine used for this connection. This parameter can be null, which indicates that implementations need not check the ssl parameters
   * @throws IllegalArgumentException if null or zero-length array is passed in for the `chain` parameter or if null or zero-length string is passed in for the `authType` parameter
   * @throws CertificateException if the certificate chain is not trusted by this TrustManager
   */
  public void checkServerTrusted(X509Certificate[] chain, String authType, SSLEngine engine);
}
