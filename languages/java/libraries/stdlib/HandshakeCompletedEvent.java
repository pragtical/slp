import javax.net.ssl.HandshakeCompletedEvent;

/**
 * This event indicates that an SSL handshake completed on a given SSL connection.
 */
public class HandshakeCompletedEvent extends EventObject {

  /**
   * Constructs a new HandshakeCompletedEvent.
   * @param sock the SSLSocket acting as the source of the event
   * @param s the SSLSession this event is associated with
   */
  public HandshakeCompletedEvent(SSLSocket sock, SSLSession s);

  /**
   * Returns the session that triggered this event.
   * @return the `SSLSession` for this handshake
   */
  public SSLSession getSession();

  /**
   * Returns the cipher suite in use by the session which was produced by the handshake.
   * @return the name of the cipher suite negotiated during this session.
   */
  public String getCipherSuite();

  /**
   * Returns the certificate(s) that were sent to the peer during handshaking.
   * @return an ordered array of certificates, with the local certificate first followed by any certificate authorities. If no certificates were sent, then null is returned.
   */
  public Certificate[] getLocalCertificates();

  /**
   * Returns the identity of the peer which was established as part of defining the session.
   * @return an ordered array of the peer certificates, with the peer's own certificate first followed by any certificate authorities.
   * @throws SSLPeerUnverifiedException if the peer is not verified.
   */
  public Certificate[] getPeerCertificates();

  /**
   * Returns the identity of the peer which was identified as part of defining the session.
   * @return an ordered array of peer X.509 certificates, with the peer's own certificate first followed by any certificate authorities. (The certificates are in the original JSSE `javax.security.cert.X509Certificate` format).
   * @throws SSLPeerUnverifiedException if the peer is not verified.
   * @throws UnsupportedOperationException if the underlying provider does not implement the `SSLSession#getPeerCertificateChain` operation.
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
   * Returns the socket which is the source of this event.
   * @return the socket on which the connection was made.
   */
  public SSLSocket getSocket();
}
