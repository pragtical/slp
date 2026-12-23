import javax.net.ssl.SSLServerSocket;

/**
 * This class extends `ServerSocket` and provides secure server sockets using protocols such as the Secure Sockets Layer (SSL) or Transport Layer Security (TLS) protocols.
 */
public class SSLServerSocket extends ServerSocket {

  /**
   * Returns the list of cipher suites which are currently enabled for use by newly accepted connections.
   * @return an array of cipher suites enabled
   */
  public String[] getEnabledCipherSuites();

  /**
   * Sets the cipher suites enabled for use by accepted connections.
   * @param suites Names of all the cipher suites to enable
   * @throws IllegalArgumentException when one or more of ciphers named by the parameter is not supported, or when the parameter is null.
   */
  public void setEnabledCipherSuites(String[] suites);

  /**
   * Returns the names of the cipher suites which could be enabled for use on an SSL connection.
   * @return an array of cipher suite names
   */
  public String[] getSupportedCipherSuites();

  /**
   * Returns the names of the protocols which could be enabled for use.
   * @return an array of protocol names supported
   */
  public String[] getSupportedProtocols();

  /**
   * Returns the names of the protocols which are currently enabled for use by the newly accepted connections.
   * @return an array of protocol names
   */
  public String[] getEnabledProtocols();

  /**
   * Controls which particular protocols are enabled for use by accepted connections.
   * @param protocols Names of all the protocols to enable.
   * @throws IllegalArgumentException when one or more of the protocols named by the parameter is not supported or when the protocols parameter is null.
   */
  public void setEnabledProtocols(String[] protocols);

  /**
   * Controls whether `accept`ed server-mode `SSLSockets` will be initially configured to require client authentication.
   * @param need set to true if client authentication is required, or false if no client authentication is desired.
   */
  public void setNeedClientAuth(boolean need);

  /**
   * Returns true if client authentication will be required on newly `accept`ed server-mode `SSLSocket`s.
   * @return true if client authentication is required, or false if no client authentication is desired.
   */
  public boolean getNeedClientAuth();

  /**
   * Controls whether `accept`ed server-mode `SSLSockets` will be initially configured to request client authentication.
   * @param want set to true if client authentication is requested, or false if no client authentication is desired.
   */
  public void setWantClientAuth(boolean want);

  /**
   * Returns true if client authentication will be requested on newly accepted server-mode connections.
   * @return true if client authentication is requested, or false if no client authentication is desired.
   */
  public boolean getWantClientAuth();

  /**
   * Controls whether accepted connections are in the (default) SSL server mode, or the SSL client mode.
   * @param mode true if newly accepted connections should use SSL client mode.
   */
  public void setUseClientMode(boolean mode);

  /**
   * Returns true if accepted connections will be in SSL client mode.
   * @return true if the connection should use SSL client mode.
   */
  public boolean getUseClientMode();

  /**
   * Controls whether new SSL sessions may be established by the sockets which are created from this server socket.
   * @param flag true indicates that sessions may be created; this is the default. false indicates that an existing session must be resumed.
   */
  public void setEnableSessionCreation(boolean flag);

  /**
   * Returns true if new SSL sessions may be established by the sockets which are created from this server socket.
   * @return true indicates that sessions may be created; this is the default. false indicates that an existing session must be resumed
   */
  public boolean getEnableSessionCreation();

  /**
   * Returns the SSLParameters in effect for newly accepted connections.
   * @return the SSLParameters in effect for newly accepted connections
   */
  public SSLParameters getSSLParameters();

  /**
   * Applies SSLParameters to newly accepted connections.
   * @param params the parameters
   * @throws IllegalArgumentException if the setEnabledCipherSuites() or the setEnabledProtocols() call fails
   */
  public void setSSLParameters(SSLParameters params);
}
