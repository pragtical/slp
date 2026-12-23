import javax.net.ssl.HostnameVerifier;

/**
 * This class is the base interface for hostname verification.
 */
public interface HostnameVerifier {

  /**
   * Verify that the host name is an acceptable match with the server's authentication scheme.
   * @param hostname the host name
   * @param session SSLSession used on the connection to host
   * @return true if the host name is acceptable
   */
  public boolean verify(String hostname, SSLSession session);
}
