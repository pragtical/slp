import javax.net.ssl.SSLEngine;

/**
 * A class which enables secure communications using protocols such as the Secure Sockets Layer (SSL) or <A HREF="http://www.ietf.org/rfc/rfc2246.txt"> IETF RFC 2246 "Transport Layer Security" (TLS) </A> protocols, but is transport independent.
 */
public class SSLEngine {

  /**
   * Returns the host name of the peer.
   * @return the host name of the peer, or null if nothing is available.
   */
  public String getPeerHost();

  /**
   * Returns the port number of the peer.
   * @return the port number of the peer, or -1 if nothing is available.
   */
  public int getPeerPort();

  /**
   * Attempts to encode a buffer of plaintext application data into SSL/TLS/DTLS network data.
   * @param src a `ByteBuffer` containing outbound application data
   * @param dst a `ByteBuffer` to hold outbound network data
   * @return an `SSLEngineResult` describing the result of this operation.
   * @throws SSLException A problem was encountered while processing the data that caused the `SSLEngine` to abort. See the class description for more information on engine closure.
   * @throws ReadOnlyBufferException if the `dst` buffer is read-only.
   * @throws IllegalArgumentException if either `src` or `dst` is null.
   * @throws IllegalStateException if the client/server mode has not yet been set.
   */
  public SSLEngineResult wrap(ByteBuffer src, ByteBuffer dst);

  /**
   * Attempts to encode plaintext bytes from a sequence of data buffers into SSL/TLS/DTLS network data.
   * @param srcs an array of `ByteBuffers` containing the outbound application data
   * @param dst a `ByteBuffer` to hold outbound network data
   * @return an `SSLEngineResult` describing the result of this operation.
   * @throws SSLException A problem was encountered while processing the data that caused the `SSLEngine` to abort. See the class description for more information on engine closure.
   * @throws ReadOnlyBufferException if the `dst` buffer is read-only.
   * @throws IllegalArgumentException if either `srcs` or `dst` is null, or if any element in `srcs` is null.
   * @throws IllegalStateException if the client/server mode has not yet been set.
   */
  public SSLEngineResult wrap(ByteBuffer[] srcs, ByteBuffer dst);

  /**
   * Attempts to encode plaintext bytes from a subsequence of data buffers into SSL/TLS/DTLS network data.
   * @param srcs an array of `ByteBuffers` containing the outbound application data
   * @param offset The offset within the buffer array of the first buffer from which bytes are to be retrieved; it must be non-negative and no larger than `srcs.length`
   * @param length The maximum number of buffers to be accessed; it must be non-negative and no larger than `srcs.length` - `offset`
   * @param dst a `ByteBuffer` to hold outbound network data
   * @return an `SSLEngineResult` describing the result of this operation.
   * @throws SSLException A problem was encountered while processing the data that caused the `SSLEngine` to abort. See the class description for more information on engine closure.
   * @throws IndexOutOfBoundsException if the preconditions on the `offset` and `length` parameters do not hold.
   * @throws ReadOnlyBufferException if the `dst` buffer is read-only.
   * @throws IllegalArgumentException if either `srcs` or `dst` is null, or if any element in the `srcs` subsequence specified is null.
   * @throws IllegalStateException if the client/server mode has not yet been set.
   */
  public SSLEngineResult wrap(ByteBuffer[] srcs, int offset, int length, ByteBuffer dst);

  /**
   * Attempts to decode SSL/TLS/DTLS network data into a plaintext application data buffer.
   * @param src a `ByteBuffer` containing inbound network data.
   * @param dst a `ByteBuffer` to hold inbound application data.
   * @return an `SSLEngineResult` describing the result of this operation.
   * @throws SSLException A problem was encountered while processing the data that caused the `SSLEngine` to abort. See the class description for more information on engine closure.
   * @throws ReadOnlyBufferException if the `dst` buffer is read-only.
   * @throws IllegalArgumentException if either `src` or `dst` is null.
   * @throws IllegalStateException if the client/server mode has not yet been set.
   */
  public SSLEngineResult unwrap(ByteBuffer src, ByteBuffer dst);

  /**
   * Attempts to decode SSL/TLS/DTLS network data into a sequence of plaintext application data buffers.
   * @param src a `ByteBuffer` containing inbound network data.
   * @param dsts an array of `ByteBuffer`s to hold inbound application data.
   * @return an `SSLEngineResult` describing the result of this operation.
   * @throws SSLException A problem was encountered while processing the data that caused the `SSLEngine` to abort. See the class description for more information on engine closure.
   * @throws ReadOnlyBufferException if any of the `dst` buffers are read-only.
   * @throws IllegalArgumentException if either `src` or `dsts` is null, or if any element in `dsts` is null.
   * @throws IllegalStateException if the client/server mode has not yet been set.
   */
  public SSLEngineResult unwrap(ByteBuffer src, ByteBuffer[] dsts);

  /**
   * Attempts to decode SSL/TLS/DTLS network data into a subsequence of plaintext application data buffers.
   * @param src a `ByteBuffer` containing inbound network data.
   * @param dsts an array of `ByteBuffer`s to hold inbound application data.
   * @param offset The offset within the buffer array of the first buffer from which bytes are to be transferred; it must be non-negative and no larger than `dsts.length`.
   * @param length The maximum number of buffers to be accessed; it must be non-negative and no larger than `dsts.length` - `offset`.
   * @return an `SSLEngineResult` describing the result of this operation.
   * @throws SSLException A problem was encountered while processing the data that caused the `SSLEngine` to abort. See the class description for more information on engine closure.
   * @throws IndexOutOfBoundsException If the preconditions on the `offset` and `length` parameters do not hold.
   * @throws ReadOnlyBufferException if any of the `dst` buffers are read-only.
   * @throws IllegalArgumentException if either `src` or `dsts` is null, or if any element in the `dsts` subsequence specified is null.
   * @throws IllegalStateException if the client/server mode has not yet been set.
   */
  public SSLEngineResult unwrap(ByteBuffer src, ByteBuffer[] dsts, int offset, int length);

  /**
   * Returns a delegated `Runnable` task for this `SSLEngine`.
   * @return a delegated `Runnable` task, or null if none are available.
   */
  public Runnable getDelegatedTask();

  /**
   * Signals that no more inbound network data will be sent to this `SSLEngine`.
   * @throws SSLException if this engine has not received the proper SSL/TLS/DTLS close notification message from the peer.
   */
  public void closeInbound();

  /**
   * Returns whether `#unwrap(ByteBuffer, ByteBuffer)` will accept any more inbound data messages.
   * @return true if the `SSLEngine` will not consume any more network data (and by implication, will not produce any more application data.)
   */
  public boolean isInboundDone();

  /**
   * Signals that no more outbound application data will be sent on this `SSLEngine`.
   */
  public void closeOutbound();

  /**
   * Returns whether `#wrap(ByteBuffer, ByteBuffer)` will produce any more outbound data messages.
   * @return true if the `SSLEngine` will not produce any more network data
   */
  public boolean isOutboundDone();

  /**
   * Returns the names of the cipher suites which could be enabled for use on this engine.
   * @return an array of cipher suite names
   */
  public String[] getSupportedCipherSuites();

  /**
   * Returns the names of the SSL cipher suites which are currently enabled for use on this engine.
   * @return an array of cipher suite names
   */
  public String[] getEnabledCipherSuites();

  /**
   * Sets the cipher suites enabled for use on this engine.
   * @param suites Names of all the cipher suites to enable
   * @throws IllegalArgumentException when one or more of the ciphers named by the parameter is not supported, or when the parameter is null.
   */
  public void setEnabledCipherSuites(String[] suites);

  /**
   * Returns the names of the protocols which could be enabled for use with this `SSLEngine`.
   * @return an array of protocols supported
   */
  public String[] getSupportedProtocols();

  /**
   * Returns the names of the protocol versions which are currently enabled for use with this `SSLEngine`.
   * @return an array of protocols
   */
  public String[] getEnabledProtocols();

  /**
   * Set the protocol versions enabled for use on this engine.
   * @param protocols Names of all the protocols to enable.
   * @throws IllegalArgumentException when one or more of the protocols named by the parameter is not supported or when the protocols parameter is null.
   */
  public void setEnabledProtocols(String[] protocols);

  /**
   * Returns the `SSLSession` in use in this `SSLEngine`.
   * @return the `SSLSession` for this `SSLEngine`
   */
  public SSLSession getSession();

  /**
   * Returns the `SSLSession` being constructed during a SSL/TLS/DTLS handshake.
   * @return null if this instance is not currently handshaking, or if the current handshake has not progressed far enough to create a basic SSLSession. Otherwise, this method returns the `SSLSession` currently being negotiated.
   * @throws UnsupportedOperationException if the underlying provider does not implement the operation.
   */
  public SSLSession getHandshakeSession();

  /**
   * Begins handshaking on this `SSLEngine`.
   * @throws SSLException if a problem was encountered while signaling the `SSLEngine` to begin a new handshake. See the class description for more information on engine closure.
   * @throws IllegalStateException if the client/server mode has not yet been set.
   */
  public void beginHandshake();

  /**
   * Returns the current handshake status for this `SSLEngine`.
   * @return the current `SSLEngineResult.HandshakeStatus`.
   */
  public SSLEngineResult.HandshakeStatus getHandshakeStatus();

  /**
   * Configures the engine to use client (or server) mode when handshaking.
   * @param mode true if the engine should start its handshaking in "client" mode
   * @throws IllegalArgumentException if a mode change is attempted after the initial handshake has begun.
   */
  public void setUseClientMode(boolean mode);

  /**
   * Returns true if the engine is set to use client mode when handshaking.
   * @return true if the engine should do handshaking in "client" mode
   */
  public boolean getUseClientMode();

  /**
   * Configures the engine to require client authentication.
   * @param need set to true if client authentication is required, or false if no client authentication is desired.
   */
  public void setNeedClientAuth(boolean need);

  /**
   * Returns true if the engine will require client authentication.
   * @return true if client authentication is required, or false if no client authentication is desired.
   */
  public boolean getNeedClientAuth();

  /**
   * Configures the engine to request client authentication.
   * @param want set to true if client authentication is requested, or false if no client authentication is desired.
   */
  public void setWantClientAuth(boolean want);

  /**
   * Returns true if the engine will request client authentication.
   * @return true if client authentication is requested, or false if no client authentication is desired.
   */
  public boolean getWantClientAuth();

  /**
   * Controls whether new SSL sessions may be established by this engine.
   * @param flag true indicates that sessions may be created; this is the default. false indicates that an existing session must be resumed
   */
  public void setEnableSessionCreation(boolean flag);

  /**
   * Returns true if new SSL sessions may be established by this engine.
   * @return true indicates that sessions may be created; this is the default. false indicates that an existing session must be resumed
   */
  public boolean getEnableSessionCreation();

  /**
   * Returns the SSLParameters in effect for this SSLEngine.
   * @return the SSLParameters in effect for this SSLEngine.
   */
  public SSLParameters getSSLParameters();

  /**
   * Applies SSLParameters to this engine.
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
   * @param selector the callback function, or null to disable the callback functionality.
   * @throws UnsupportedOperationException if the underlying provider does not implement the operation.
   */
  public void setHandshakeApplicationProtocolSelector(BiFunction<SSLEngine, List<String>, String> selector);

  /**
   * Retrieves the callback function that selects an application protocol value during a SSL/TLS/DTLS handshake.
   * @return the callback function, or null if none has been set.
   * @throws UnsupportedOperationException if the underlying provider does not implement the operation.
   */
  public BiFunction<SSLEngine, List<String>, String> getHandshakeApplicationProtocolSelector();
}
