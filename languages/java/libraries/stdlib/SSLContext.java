import javax.net.ssl.SSLContext;

/**
 * Instances of this class represent a secure socket protocol implementation which acts as a factory for secure socket factories or `SSLEngine`s.
 */
public class SSLContext {

  /**
   * Returns the default SSL context.
   * @return the default SSL context
   * @throws NoSuchAlgorithmException if the `SSLContext.getInstance()` call fails
   */
  public static SSLContext getDefault();

  /**
   * Sets the default SSL context.
   * @param context the SSLContext
   * @throws NullPointerException if context is null
   */
  public static void setDefault(SSLContext context);

  /**
   * Returns a `SSLContext` object that implements the specified secure socket protocol.
   * @param protocol the standard name of the requested protocol. See the SSLContext section in the Java Security Standard Algorithm Names Specification for information about standard protocol names.
   * @return the new `SSLContext` object
   * @throws NoSuchAlgorithmException if no `Provider` supports a `SSLContextSpi` implementation for the specified protocol
   * @throws NullPointerException if `protocol` is `null`
   */
  public static SSLContext getInstance(String protocol);

  /**
   * Returns a `SSLContext` object that implements the specified secure socket protocol.
   * @param protocol the standard name of the requested protocol. See the SSLContext section in the Java Security Standard Algorithm Names Specification for information about standard protocol names.
   * @param provider the name of the provider.
   * @return the new `SSLContext` object
   * @throws IllegalArgumentException if the provider name is `null` or empty
   * @throws NoSuchAlgorithmException if a `SSLContextSpi` implementation for the specified protocol is not available from the specified provider
   * @throws NoSuchProviderException if the specified provider is not registered in the security provider list
   * @throws NullPointerException if `protocol` is `null`
   */
  public static SSLContext getInstance(String protocol, String provider);

  /**
   * Returns a `SSLContext` object that implements the specified secure socket protocol.
   * @param protocol the standard name of the requested protocol. See the SSLContext section in the Java Security Standard Algorithm Names Specification for information about standard protocol names.
   * @param provider an instance of the provider.
   * @return the new `SSLContext` object
   * @throws IllegalArgumentException if the provider is `null`
   * @throws NoSuchAlgorithmException if a `SSLContextSpi` implementation for the specified protocol is not available from the specified `Provider` object
   * @throws NullPointerException if `protocol` is `null`
   */
  public static SSLContext getInstance(String protocol, Provider provider);

  /**
   * Returns the protocol name of this `SSLContext` object.
   * @return the protocol name of this `SSLContext` object.
   */
  public String getProtocol();

  /**
   * Returns the provider of this `SSLContext` object.
   * @return the provider of this `SSLContext` object
   */
  public Provider getProvider();

  /**
   * Initializes this context.
   * @param km the sources of authentication keys or null
   * @param tm the sources of peer authentication trust decisions or null
   * @param random the source of randomness for this generator or null
   * @throws KeyManagementException if this operation fails
   */
  public void init(KeyManager[] km, TrustManager[] tm, SecureRandom random);

  /**
   * Returns a `SocketFactory` object for this context.
   * @return the `SocketFactory` object
   * @throws UnsupportedOperationException if the underlying provider does not implement the operation.
   * @throws IllegalStateException if the SSLContextImpl requires initialization and the `init()` has not been called
   */
  public SSLSocketFactory getSocketFactory();

  /**
   * Returns a `ServerSocketFactory` object for this context.
   * @return the `ServerSocketFactory` object
   * @throws UnsupportedOperationException if the underlying provider does not implement the operation.
   * @throws IllegalStateException if the SSLContextImpl requires initialization and the `init()` has not been called
   */
  public SSLServerSocketFactory getServerSocketFactory();

  /**
   * Creates a new `SSLEngine` using this context.
   * @return the `SSLEngine` object
   * @throws UnsupportedOperationException if the underlying provider does not implement the operation.
   * @throws IllegalStateException if the SSLContextImpl requires initialization and the `init()` has not been called
   */
  public SSLEngine createSSLEngine();

  /**
   * Creates a new `SSLEngine` using this context using advisory peer information.
   * @param peerHost the non-authoritative name of the host
   * @param peerPort the non-authoritative port
   * @return the new `SSLEngine` object
   * @throws UnsupportedOperationException if the underlying provider does not implement the operation.
   * @throws IllegalStateException if the SSLContextImpl requires initialization and the `init()` has not been called
   */
  public SSLEngine createSSLEngine(String peerHost, int peerPort);

  /**
   * Returns the server session context, which represents the set of SSL sessions available for use during the handshake phase of server-side SSL sockets.
   * @return server session context bound to this SSL context
   */
  public SSLSessionContext getServerSessionContext();

  /**
   * Returns the client session context, which represents the set of SSL sessions available for use during the handshake phase of client-side SSL sockets.
   * @return client session context bound to this SSL context
   */
  public SSLSessionContext getClientSessionContext();

  /**
   * Returns a copy of the SSLParameters indicating the default settings for this SSL context.
   * @return a copy of the SSLParameters object with the default settings
   * @throws UnsupportedOperationException if the default SSL parameters could not be obtained.
   */
  public SSLParameters getDefaultSSLParameters();

  /**
   * Returns a copy of the SSLParameters indicating the supported settings for this SSL context.
   * @return a copy of the SSLParameters object with the supported settings
   * @throws UnsupportedOperationException if the supported SSL parameters could not be obtained.
   */
  public SSLParameters getSupportedSSLParameters();
}
