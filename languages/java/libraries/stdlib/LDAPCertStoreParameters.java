import java.security.cert.LDAPCertStoreParameters;

/**
 * Parameters used as input for the LDAP `CertStore` algorithm.
 */
public class LDAPCertStoreParameters extends CertStoreParameters {

  /**
   * Creates an instance of `LDAPCertStoreParameters` with the specified parameter values.
   * @param serverName the DNS name of the LDAP server
   * @param port the port number of the LDAP server
   * @throws NullPointerException if `serverName` is `null`
   */
  public LDAPCertStoreParameters(String serverName, int port);

  /**
   * Creates an instance of `LDAPCertStoreParameters` with the specified server name and a default port of 389.
   * @param serverName the DNS name of the LDAP server
   * @throws NullPointerException if `serverName` is `null`
   */
  public LDAPCertStoreParameters(String serverName);

  /**
   * Creates an instance of `LDAPCertStoreParameters` with the default parameter values (server name "localhost", port 389).
   */
  public LDAPCertStoreParameters();

  /**
   * Returns the DNS name of the LDAP server.
   * @return the name (not `null`)
   */
  public String getServerName();

  /**
   * Returns the port number of the LDAP server.
   * @return the port number
   */
  public int getPort();

  /**
   * Returns a copy of this object.
   * @return the copy
   */
  public Object clone();

  /**
   * Returns a formatted string describing the parameters.
   * @return a formatted string describing the parameters
   */
  public String toString();
}
