import javax.net.ssl.SSLSession;

/**
 * In SSL, sessions are used to describe an ongoing relationship between two entities.
 */
public interface SSLSession {

  /**
   * Returns the identifier assigned to this Session.
   * @return the Session identifier
   */
  public byte[] getId();

  /**
   * Returns the context in which this session is bound.
   * @return the session context used for this session, or null if the context is unavailable.
   */
  public SSLSessionContext getSessionContext();

  /**
   * Returns the time at which this Session representation was created, in milliseconds since midnight, January 1, 1970 UTC.
   * @return the time this Session was created
   */
  public long getCreationTime();

  /**
   * Returns the last time this Session representation was accessed by the session level infrastructure, in milliseconds since midnight, January 1, 1970 UTC.
   * @return the last time this Session was accessed
   */
  public long getLastAccessedTime();

  /**
   * Invalidates the session.
   */
  public void invalidate();

  /**
   * Returns whether this session is valid and available for resuming or joining.
   * @return true if this session may be rejoined.
   */
  public boolean isValid();

  /**
   * Binds the specified `value` object into the session's application layer data with the given `name`.
   * @param name the name to which the data object will be bound. This may not be null.
   * @param value the data object to be bound. This may not be null.
   * @throws IllegalArgumentException if either argument is null.
   */
  public void putValue(String name, Object value);

  /**
   * Returns the object bound to the given name in the session's application layer data.
   * @param name the name of the binding to find.
   * @return the value bound to that name, or null if the binding does not exist.
   * @throws IllegalArgumentException if the argument is null.
   */
  public Object getValue(String name);

  /**
   * Removes the object bound to the given name in the session's application layer data.
   * @param name the name of the object to remove
   * @throws IllegalArgumentException if the argument is null.
   */
  public void removeValue(String name);

  /**
   * Returns an array of the names of all the application layer data objects bound into the Session.
   * @return a non-null (possibly empty) array of names of the objects bound to this Session.
   */
  public String[] getValueNames();

  /**
   * Returns the identity of the peer which was established as part of defining the session.
   * @return an ordered array of peer certificates, with the peer's own certificate first followed by any certificate authorities.
   * @throws SSLPeerUnverifiedException if the peer's identity has not been verified
   */
  public Certificate[] getPeerCertificates();

  /**
   * Returns the certificate(s) that were sent to the peer during handshaking.
   * @return an ordered array of certificates, with the local certificate first followed by any certificate authorities. If no certificates were sent, then null is returned.
   */
  public Certificate[] getLocalCertificates();

  /**
   * Returns the identity of the peer which was identified as part of defining the session.
   * @return an ordered array of peer X.509 certificates, with the peer's own certificate first followed by any certificate authorities. (The certificates are in the original JSSE certificate `javax.security.cert.X509Certificate` format.)
   * @throws SSLPeerUnverifiedException if the peer's identity has not been verified.
   * @throws UnsupportedOperationException if the underlying provider does not implement the operation.
   */
  public X509Certificate[] getPeerCertificateChain();

  /**
   * Returns the identity of the peer which was established as part of defining the session.
   * @return the peer's principal. Returns an X500Principal of the end-entity certificate for X509-based cipher suites, and KerberosPrincipal for Kerberos cipher suites.
   * @throws SSLPeerUnverifiedException if the peer's identity has not been verified
   */
  public Principal getPeerPrincipal();

  /**
   * Returns the principal that was sent to the peer during handshaking.
   * @return the principal sent to the peer. Returns an X500Principal of the end-entity certificate for X509-based cipher suites, and KerberosPrincipal for Kerberos cipher suites. If no principal was sent, then null is returned.
   */
  public Principal getLocalPrincipal();

  /**
   * Returns the name of the SSL cipher suite which is used for all connections in the session.
   * @return the name of the session's cipher suite
   */
  public String getCipherSuite();

  /**
   * Returns the standard name of the protocol used for all connections in the session.
   * @return the standard name of the protocol used for all connections in the session.
   */
  public String getProtocol();

  /**
   * Returns the host name of the peer in this session.
   * @return the host name of the peer host, or null if no information is available.
   */
  public String getPeerHost();

  /**
   * Returns the port number of the peer in this session.
   * @return the port number of the peer host, or -1 if no information is available.
   */
  public int getPeerPort();

  /**
   * Gets the current size of the largest SSL/TLS/DTLS packet that is expected when using this session.
   * @return the current maximum expected network packet size
   */
  public int getPacketBufferSize();

  /**
   * Gets the current size of the largest application data that is expected when using this session.
   * @return the current maximum expected application packet size
   */
  public int getApplicationBufferSize();
}
