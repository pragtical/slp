import javax.net.ssl.SSLSocket;

/**
 * This class extends `Socket` and provides secure sockets using protocols such as the "Secure Sockets Layer" (SSL) or IETF "Transport Layer Security" (TLS) protocols.
 */
public class SSLSocket extends Socket {

  /**
   * Returns the names of the cipher suites which could be enabled for use on this connection.
   * @return an array of cipher suite names
   */
  public String[] getSupportedCipherSuites();

  /**
   * Returns the names of the SSL cipher suites which are currently enabled for use on this connection.
   * @return an array of cipher suite names
   */
  public String[] getEnabledCipherSuites();

  /**
   * Sets the cipher suites enabled for use on this connection.
   * @param suites Names of all the cipher suites to enable
   * @throws IllegalArgumentException when one or more of the ciphers named by the parameter is not supported, or when the parameter is null.
   */
  public void setEnabledCipherSuites(String[] suites);

  /**
   * Returns the names of the protocols which could be enabled for use on an SSL connection.
   * @return an array of protocols supported
   */
  public String[] getSupportedProtocols();

  /**
   * Returns the names of the protocol versions which are currently enabled for use on this connection.
   * @return an array of protocols
   */
  public String[] getEnabledProtocols();

  /**
   * Sets the protocol versions enabled for use on this connection.
   * @param protocols Names of all the protocols to enable.
   * @throws IllegalArgumentException when one or more of the protocols named by the parameter is not supported or when the protocols parameter is null.
   */
  public void setEnabledProtocols(String[] protocols);

  /**
   * Returns the SSL Session in use by this connection.
   * @return the `SSLSession`
   */
  public SSLSession getSession();

  /**
   * Returns the `SSLSession` being constructed during a SSL/TLS handshake.
   * @return null if this instance is not currently handshaking, or if the current handshake has not progressed far enough to create a basic SSLSession. Otherwise, this method returns the `SSLSession` currently being negotiated.
   * @throws UnsupportedOperationException if the underlying provider does not implement the operation.
   */
  public SSLSession getHandshakeSession();

  /**
   * Registers an event listener to receive notifications that an SSL handshake has completed on this connection.
   * @param listener the HandShake Completed event listener
   * @throws IllegalArgumentException if the argument is null.
   */
  public void addHandshakeCompletedListener(HandshakeCompletedListener listener);

  /**
   * Removes a previously registered handshake completion listener.
   * @param listener the HandShake Completed event listener
   * @throws IllegalArgumentException if the listener is not registered, or the argument is null.
   */
  public void removeHandshakeCompletedListener(HandshakeCompletedListener listener);

  /**
   * Starts handshaking on this `SSLSocket`.
   * @throws IOException on a network level error
   */
  public void startHandshake();

  /**
   * Configures the socket to use client (or server) mode when handshaking.
   * @param mode true if the socket should start its handshaking in "client" mode
   * @throws IllegalArgumentException if a mode change is attempted after the initial handshake has begun.
   */
  public void setUseClientMode(boolean mode);

  /**
   * Returns true if the socket is set to use client mode when handshaking.
   * @return true if the socket should do handshaking in "client" mode
   */
  public boolean getUseClientMode();

  /**
   * Configures the socket to require client authentication.
   * @param need set to true if client authentication is required, or false if no client authentication is desired.
   */
  public void setNeedClientAuth(boolean need);

  /**
   * Returns true if the socket will require client authentication.
   * @return true if client authentication is required, or false if no client authentication is desired.
   */
  public boolean getNeedClientAuth();

  /**
   * Configures the socket to request client authentication.
   * @param want set to true if client authentication is requested, or false if no client authentication is desired.
   */
  public void setWantClientAuth(boolean want);

  /**
   * Returns true if the socket will request client authentication.
   * @return true if client authentication is requested, or false if no client authentication is desired.
   */
  public boolean getWantClientAuth();

  /**
   * Controls whether new SSL sessions may be established by this socket.
   * @param flag true indicates that sessions may be created; this is the default. false indicates that an existing session must be resumed
   */
  public void setEnableSessionCreation(boolean flag);

  /**
   * Returns true if new SSL sessions may be established by this socket.
   * @return true indicates that sessions may be created; this is the default. false indicates that an existing session must be resumed
   */
  public boolean getEnableSessionCreation();

  /**
   * Returns the SSLParameters in effect for this SSLSocket.
   * @return the SSLParameters in effect for this SSLSocket.
   */
  public SSLParameters getSSLParameters();

  /**
   * Applies SSLParameters to this socket.
   * @param params the parameters
   * @throws IllegalArgumentException if the setEnabledCipherSuites() or the setEnabledProtocols() call fails
   */
  public void setSSLParameters(SSLParameters params);

  /**
   * Returns the most recent application protocol value negotiated for this connection.
   * @return null if it has not yet been determined if application protocols might be used for this connection, an empty `String` if application protocols values will not be used, or a non-empty application protocol `String` if a value was successfully negotiated.
   * @throws UnsupportedOperationException if the underlying provider does not implement the operation.
   */
  public String getApplicationProtocol();

  /**
   * Returns the application protocol value negotiated on a SSL/TLS handshake currently in progress.
   * @return null if it has not yet been determined if application protocols might be used for this handshake, an empty `String` if application protocols values will not be used, or a non-empty application protocol `String` if a value was successfully negotiated.
   * @throws UnsupportedOperationException if the underlying provider does not implement the operation.
   */
  public String getHandshakeApplicationProtocol();

  /**
   * Registers a callback function that selects an application protocol value for a SSL/TLS/DTLS handshake.
   * @param selector the callback function, or null to de-register.
   * @throws UnsupportedOperationException if the underlying provider does not implement the operation.
   */
  public void setHandshakeApplicationProtocolSelector(BiFunction<SSLSocket, List<String>, String> selector);

  /**
   * Retrieves the callback function that selects an application protocol value during a SSL/TLS/DTLS handshake.
   * @return the callback function, or null if none has been set.
   * @throws UnsupportedOperationException if the underlying provider does not implement the operation.
   */
  public BiFunction<SSLSocket, List<String>, String> getHandshakeApplicationProtocolSelector();
}
