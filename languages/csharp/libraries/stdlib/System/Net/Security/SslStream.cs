using System.Net.Security;

/// <summary>Provides a stream used for client-server communication that uses the Secure Socket Layer (SSL) security protocol to authenticate the server and optionally the client.</summary>
public class SslStream : AuthenticatedStream {

  /// <summary>Gets a `System.Boolean` value that indicates whether the underlying stream is readable.</summary>
  /// <returns>`true` if authentication has occurred and the underlying stream is readable; otherwise `false`.</returns>
  public bool CanRead { get; }

  /// <summary>Gets a `System.Boolean` value that indicates whether the underlying stream is seekable.</summary>
  /// <returns>This property always returns `false`.</returns>
  public bool CanSeek { get; }

  /// <summary>Gets a `System.Boolean` value that indicates whether the underlying stream supports time-outs.</summary>
  /// <returns>`true` if the underlying stream supports time-outs; otherwise, `false`.</returns>
  public bool CanTimeout { get; }

  /// <summary>Gets a `System.Boolean` value that indicates whether the underlying stream is writable.</summary>
  /// <returns>`true` if authentication has occurred and the underlying stream is writable; otherwise `false`.</returns>
  public bool CanWrite { get; }

  /// <summary>Gets a `System.Boolean` value that indicates whether the certificate revocation list is checked during the certificate validation process.</summary>
  /// <returns>`true` if the certificate revocation list is checked; otherwise, `false`.</returns>
  public bool CheckCertRevocationStatus { get; }

  /// <summary>Gets a value that identifies the bulk encryption algorithm used by this `System.Net.Security.SslStream`.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Security.SslStream.CipherAlgorithm` property was accessed before the completion of the authentication process or the authentication process failed.</exception>
  /// <returns>A value that identifies the bulk encryption algorithm used by this `System.Net.Security.SslStream`.</returns>
  public CipherAlgorithmType CipherAlgorithm { get; }

  /// <summary>Gets a value that identifies the strength of the cipher algorithm used by this `System.Net.Security.SslStream`.</summary>
  /// <returns>An `System.Int32` value that specifies the strength of the algorithm, in bits.</returns>
  public int CipherStrength { get; }

  /// <summary>Gets the algorithm used for generating message authentication codes (MACs).</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Security.SslStream.HashAlgorithm` property was accessed before the completion of the authentication process or the authentication process failed.</exception>
  /// <returns>The algorithm used for generating message authentication codes (MACs).</returns>
  public HashAlgorithmType HashAlgorithm { get; }

  /// <summary>Gets a value that identifies the strength of the hash algorithm used by this instance.</summary>
  /// <returns>An `System.Int32` value that specifies the strength of the `System.Security.Authentication.HashAlgorithmType` algorithm, in bits. Valid values are 128 or 160.</returns>
  public int HashStrength { get; }

  /// <summary>Gets a `System.Boolean` value that indicates whether authentication was successful.</summary>
  /// <returns>`true` if successful authentication occurred; otherwise, `false`.</returns>
  public bool IsAuthenticated { get; }

  /// <summary>Gets a `System.Boolean` value that indicates whether this `System.Net.Security.SslStream` uses data encryption.</summary>
  /// <returns>`true` if data is encrypted before being transmitted over the network and decrypted when it reaches the remote endpoint; otherwise `false`.</returns>
  public bool IsEncrypted { get; }

  /// <summary>Gets a `System.Boolean` value that indicates whether both server and client have been authenticated.</summary>
  /// <returns>`true` if both server and client have been authenticated; otherwise `false`.</returns>
  public bool IsMutuallyAuthenticated { get; }

  /// <summary>Gets a `System.Boolean` value that indicates whether the local side of the connection used by this `System.Net.Security.SslStream` was authenticated as the server.</summary>
  /// <returns>`true` if the local endpoint was successfully authenticated as the server side of the authenticated connection; otherwise `false`.</returns>
  public bool IsServer { get; }

  /// <summary>Gets a `System.Boolean` value that indicates whether the data sent using this stream is signed.</summary>
  /// <returns>`true` if the data is signed before being transmitted; otherwise `false`.</returns>
  public bool IsSigned { get; }

  /// <summary>Gets the key exchange algorithm used by this `System.Net.Security.SslStream`.</summary>
  /// <returns>An `System.Security.Authentication.ExchangeAlgorithmType` value.</returns>
  public ExchangeAlgorithmType KeyExchangeAlgorithm { get; }

  /// <summary>Gets a value that identifies the strength of the key exchange algorithm used by this instance.</summary>
  /// <returns>An `System.Int32` value that specifies the strength of the `System.Security.Authentication.ExchangeAlgorithmType` algorithm, in bits.</returns>
  public int KeyExchangeStrength { get; }

  /// <summary>Gets the length of the underlying stream.</summary>
  /// <exception cref="T:System.NotSupportedException">Getting the value of this property is not supported when the underlying stream is a `System.Net.Sockets.NetworkStream`.</exception>
  /// <returns>The length of the underlying stream.</returns>
  public long Length { get; }

  /// <summary>Gets the certificate used to authenticate the local endpoint.</summary>
  /// <exception cref="T:System.InvalidOperationException">Authentication failed or has not occurred.</exception>
  /// <returns>An X509Certificate object that represents the certificate supplied for authentication or `null` if no certificate was supplied.</returns>
  public X509Certificate LocalCertificate { get; }

  /// <summary>The negotiated application protocol in TLS handshake.</summary>
  public SslApplicationProtocol NegotiatedApplicationProtocol { get; }

  /// <summary>Gets the cipher suite that was negotiated for this connection.</summary>
  /// <exception cref="T:System.InvalidOperationException">The property was accessed before the completion of the authentication process or the authentication process failed.</exception>
  /// <returns>One of the enumeration values that identifies the cipher suite that was negotiated for this connection.</returns>
  public TlsCipherSuite NegotiatedCipherSuite { get; }

  /// <summary>Gets or sets the current position in the underlying stream.</summary>
  /// <exception cref="T:System.NotSupportedException">Setting this property is not supported. -or- Getting the value of this property is not supported when the underlying stream is a `System.Net.Sockets.NetworkStream`.</exception>
  /// <returns>The current position in the underlying stream.</returns>
  public long Position { get; set; }

  /// <summary>Gets or sets the amount of time, expressed in milliseconds, a read operation blocks waiting for data.</summary>
  /// <returns>The amount of time, in milliseconds, that elapses before a synchronous read operation fails.</returns>
  public int ReadTimeout { get; set; }

  /// <summary>Gets the certificate used to authenticate the remote endpoint.</summary>
  /// <exception cref="T:System.InvalidOperationException">Authentication failed or has not occurred.</exception>
  /// <returns>An X509Certificate object that represents the certificate supplied for authentication or `null` if no certificate was supplied.</returns>
  public X509Certificate RemoteCertificate { get; }

  /// <summary>Gets a value that indicates the security protocol used to authenticate this connection.</summary>
  /// <returns>The `System.Security.Authentication.SslProtocols` value that represents protocols used for authentication.</returns>
  public SslProtocols SslProtocol { get; }

  /// <summary>Gets the name of the server the client is trying to connect to. That name is used for server certificate validation. It can be a DNS name or an IP address.</summary>
  /// <returns>The name of the server the client is trying to connect to.</returns>
  public string TargetHostName { get; }

  /// <summary>Gets the `System.Net.TransportContext` used for authentication using extended protection.</summary>
  /// <returns>The `System.Net.TransportContext` object that contains the channel binding token (CBT) used for extended protection.</returns>
  public TransportContext TransportContext { get; }

  /// <summary>Gets or sets the amount of time a write operation blocks waiting for data.</summary>
  /// <returns>The amount of time that elapses before a synchronous write operation fails.</returns>
  public int WriteTimeout { get; set; }

  /// <summary>Initializes a new instance of the `System.Net.Security.SslStream` class using the specified `System.IO.Stream`.</summary>
  /// <param name="innerStream">A `System.IO.Stream` object used by the `System.Net.Security.SslStream` for sending and receiving data.</param>
  /// <exception cref="T:System.ArgumentException">`innerStream` is not readable. -or- `innerStream` is not writable.</exception>
  /// <exception cref="T:System.ArgumentNullException">`innerStream` is `null`. -or- `innerStream` is equal to `System.IO.Stream.Null`.</exception>
  public SslStream(Stream innerStream);

  /// <summary>Initializes a new instance of the `System.Net.Security.SslStream` class using the specified `System.IO.Stream` and stream closure behavior.</summary>
  /// <param name="innerStream">A `System.IO.Stream` object used by the `System.Net.Security.SslStream` for sending and receiving data.</param>
  /// <param name="leaveInnerStreamOpen">A Boolean value that indicates the closure behavior of the `System.IO.Stream` object used by the `System.Net.Security.SslStream` for sending and receiving data. This parameter indicates if the inner stream is left open.</param>
  /// <exception cref="T:System.ArgumentException">`innerStream` is not readable. -or- `innerStream` is not writable.</exception>
  /// <exception cref="T:System.ArgumentNullException">`innerStream` is `null`. -or- `innerStream` is equal to `System.IO.Stream.Null`.</exception>
  public SslStream(Stream innerStream, bool leaveInnerStreamOpen);

  /// <summary>Initializes a new instance of the `System.Net.Security.SslStream` class using the specified `System.IO.Stream`, stream closure behavior and certificate validation delegate.</summary>
  /// <param name="innerStream">A `System.IO.Stream` object used by the `System.Net.Security.SslStream` for sending and receiving data.</param>
  /// <param name="leaveInnerStreamOpen">A Boolean value that indicates the closure behavior of the `System.IO.Stream` object used by the `System.Net.Security.SslStream` for sending and receiving data. This parameter indicates if the inner stream is left open.</param>
  /// <param name="userCertificateValidationCallback">A `System.Net.Security.RemoteCertificateValidationCallback` delegate responsible for validating the certificate supplied by the remote party.</param>
  /// <exception cref="T:System.ArgumentException">`innerStream` is not readable. -or- `innerStream` is not writable.</exception>
  /// <exception cref="T:System.ArgumentNullException">`innerStream` is `null`. -or- `innerStream` is equal to `System.IO.Stream.Null`.</exception>
  public SslStream(Stream innerStream, bool leaveInnerStreamOpen, RemoteCertificateValidationCallback userCertificateValidationCallback);

  /// <summary>Initializes a new instance of the `System.Net.Security.SslStream` class using the specified `System.IO.Stream`, stream closure behavior, certificate validation delegate and certificate selection delegate.</summary>
  /// <param name="innerStream">A `System.IO.Stream` object used by the `System.Net.Security.SslStream` for sending and receiving data.</param>
  /// <param name="leaveInnerStreamOpen">A Boolean value that indicates the closure behavior of the `System.IO.Stream` object used by the `System.Net.Security.SslStream` for sending and receiving data. This parameter indicates if the inner stream is left open.</param>
  /// <param name="userCertificateValidationCallback">A `System.Net.Security.RemoteCertificateValidationCallback` delegate responsible for validating the certificate supplied by the remote party.</param>
  /// <param name="userCertificateSelectionCallback">A `System.Net.Security.LocalCertificateSelectionCallback` delegate responsible for selecting the certificate used for authentication.</param>
  /// <exception cref="T:System.ArgumentException">`innerStream` is not readable. -or- `innerStream` is not writable.</exception>
  /// <exception cref="T:System.ArgumentNullException">`innerStream` is `null`. -or- `innerStream` is equal to `System.IO.Stream.Null`.</exception>
  public SslStream(Stream innerStream, bool leaveInnerStreamOpen, RemoteCertificateValidationCallback userCertificateValidationCallback, LocalCertificateSelectionCallback userCertificateSelectionCallback);

  /// <summary>Initializes a new instance of the `System.Net.Security.SslStream` class using the specified `System.IO.Stream`.</summary>
  /// <param name="innerStream">A `System.IO.Stream` object used by the `System.Net.Security.SslStream` for sending and receiving data.</param>
  /// <param name="leaveInnerStreamOpen">A Boolean value that indicates the closure behavior of the `System.IO.Stream` object used by the `System.Net.Security.SslStream` for sending and receiving data. This parameter indicates if the inner stream is left open.</param>
  /// <param name="userCertificateValidationCallback">A `System.Net.Security.RemoteCertificateValidationCallback` delegate responsible for validating the certificate supplied by the remote party.</param>
  /// <param name="userCertificateSelectionCallback">A `System.Net.Security.LocalCertificateSelectionCallback` delegate responsible for selecting the certificate used for authentication.</param>
  /// <param name="encryptionPolicy">The `System.Net.Security.EncryptionPolicy` to use.</param>
  /// <exception cref="T:System.ArgumentException">`innerStream` is not readable. -or- `innerStream` is not writable. -or- `encryptionPolicy` is not valid.</exception>
  /// <exception cref="T:System.ArgumentNullException">`innerStream` is `null`. -or- `innerStream` is equal to `System.IO.Stream.Null`.</exception>
  public SslStream(Stream innerStream, bool leaveInnerStreamOpen, RemoteCertificateValidationCallback userCertificateValidationCallback, LocalCertificateSelectionCallback userCertificateSelectionCallback, EncryptionPolicy encryptionPolicy);

  /// <summary>Authenticates the server and optionally the client in a client-server connection.</summary>
  /// <param name="sslClientAuthenticationOptions">The property bag for the SSL connection.</param>
  /// <exception cref="T:System.ArgumentNullException">`sslClientAuthenticationOptions` is `null`.</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed and left this object in an unusable state.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- Server authentication using this `System.Net.Security.SslStream` was tried previously. -or- Authentication is already in progress.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  public void AuthenticateAsClient(SslClientAuthenticationOptions sslClientAuthenticationOptions);

  /// <summary>Called by clients to authenticate the server and optionally the client in a client-server connection.</summary>
  /// <param name="targetHost">The name of the server that shares this `System.Net.Security.SslStream`.</param>
  /// <exception cref="T:System.ArgumentNullException">`targetHost` is `null`.</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed and left this object in an unusable state.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- Server authentication using this `System.Net.Security.SslStream` was tried previously. -or- Authentication is already in progress.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  public void AuthenticateAsClient(string targetHost);

  /// <summary>Called by clients to authenticate the server and optionally the client in a client-server connection. The authentication process uses the specified certificate collection, and the system default SSL protocol.</summary>
  /// <param name="targetHost">The name of the server that will share this `System.Net.Security.SslStream`.</param>
  /// <param name="clientCertificates">The `System.Security.Cryptography.X509Certificates.X509CertificateCollection` that contains client certificates.</param>
  /// <param name="checkCertificateRevocation">A `System.Boolean` value that specifies whether the certificate revocation list is checked during authentication.</param>
  public void AuthenticateAsClient(string targetHost, X509CertificateCollection clientCertificates, bool checkCertificateRevocation);

  /// <summary>Called by clients to authenticate the server and optionally the client in a client-server connection. The authentication process uses the specified certificate collection and SSL protocol.</summary>
  /// <param name="targetHost">The name of the server that will share this `System.Net.Security.SslStream`.</param>
  /// <param name="clientCertificates">The `System.Security.Cryptography.X509Certificates.X509CertificateCollection` that contains client certificates.</param>
  /// <param name="enabledSslProtocols">The `System.Security.Authentication.SslProtocols` value that represents protocols used for authentication.</param>
  /// <param name="checkCertificateRevocation">A `System.Boolean` value that specifies whether the certificate revocation list is checked during authentication.</param>
  public void AuthenticateAsClient(string targetHost, X509CertificateCollection clientCertificates, SslProtocols enabledSslProtocols, bool checkCertificateRevocation);

  /// <summary>Called by clients to authenticate the server and optionally the client in a client-server connection as an asynchronous operation. The authentication process uses information specified in the `sslClientAuthenticationOptions` property bag.</summary>
  /// <param name="sslClientAuthenticationOptions">The property bag for the SSL connection.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentNullException">`sslClientAuthenticationOptions` is `null`.</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed and left this object in an unusable state.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- Server authentication using this `System.Net.Security.SslStream` was tried previously. -or- Authentication is already in progress.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task AuthenticateAsClientAsync(SslClientAuthenticationOptions sslClientAuthenticationOptions, CancellationToken cancellationToken = default);

  /// <summary>Called by clients to authenticate the server and optionally the client in a client-server connection as an asynchronous operation.</summary>
  /// <param name="targetHost">The name of the server that shares this `System.Net.Security.SslStream`.</param>
  /// <exception cref="T:System.ArgumentNullException">`targetHost` is `null`.</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed and left this object in an unusable state.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- Server authentication using this `System.Net.Security.SslStream` was tried previously. -or- Authentication is already in progress.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task AuthenticateAsClientAsync(string targetHost);

  /// <summary>Called by clients to authenticate the server and optionally the client in a client-server connection as an asynchronous operation. The authentication process uses the specified certificate collection and the system default SSL protocol.</summary>
  /// <param name="targetHost">The name of the server that will share this `System.Net.Security.SslStream`.</param>
  /// <param name="clientCertificates">The `System.Security.Cryptography.X509Certificates.X509CertificateCollection` that contains client certificates.</param>
  /// <param name="checkCertificateRevocation">A `System.Boolean` value that specifies whether the certificate revocation list is checked during authentication.</param>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed and left this object in an unusable state.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- Server authentication using this `System.Net.Security.SslStream` was tried previously. -or- Authentication is already in progress.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task AuthenticateAsClientAsync(string targetHost, X509CertificateCollection clientCertificates, bool checkCertificateRevocation);

  /// <summary>Called by clients to authenticate the server and optionally the client in a client-server connection as an asynchronous operation. The authentication process uses the specified certificate collection and SSL protocol.</summary>
  /// <param name="targetHost">The name of the server that will share this `System.Net.Security.SslStream`.</param>
  /// <param name="clientCertificates">The `System.Security.Cryptography.X509Certificates.X509CertificateCollection` that contains client certificates.</param>
  /// <param name="enabledSslProtocols">The `System.Security.Authentication.SslProtocols` value that represents protocols used for authentication.</param>
  /// <param name="checkCertificateRevocation">A `System.Boolean` value that specifies whether the certificate revocation list is checked during authentication.</param>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed and left this object in an unusable state.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- Server authentication using this `System.Net.Security.SslStream` was tried previously. -or- Authentication is already in progress.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task AuthenticateAsClientAsync(string targetHost, X509CertificateCollection clientCertificates, SslProtocols enabledSslProtocols, bool checkCertificateRevocation);

  /// <summary>Called by servers to authenticate the server and optionally the client in a client-server connection using the specified certificate.</summary>
  /// <param name="sslServerAuthenticationOptions">The property bag for the SSL connection.</param>
  /// <exception cref="T:System.ArgumentNullException">`sslServerAuthenticationOptions` is `null`.</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed and left this object in an unusable state.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- Client authentication using this `System.Net.Security.SslStream` was tried previously. -or- Authentication is already in progress.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The `erload:System.Net.Security.SslStream.AuthenticateAsServer` method is not supported on Windows 95, Windows 98, or Windows Millennium.</exception>
  public void AuthenticateAsServer(SslServerAuthenticationOptions sslServerAuthenticationOptions);

  /// <summary>Called by servers to authenticate the server and optionally the client in a client-server connection using the specified certificate.</summary>
  /// <param name="serverCertificate">The certificate used to authenticate the server.</param>
  /// <exception cref="T:System.ArgumentNullException">`serverCertificate` is `null`.</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed and left this object in an unusable state.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- Client authentication using this `System.Net.Security.SslStream` was tried previously. -or- Authentication is already in progress.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The `erload:System.Net.Security.SslStream.AuthenticateAsServer` method is not supported on Windows 95, Windows 98, or Windows Millennium.</exception>
  public void AuthenticateAsServer(X509Certificate serverCertificate);

  /// <summary>Called by servers to authenticate the server and optionally the client in a client-server connection using the specified certificates and requirements, and using the system default security protocol.</summary>
  /// <param name="serverCertificate">The X509Certificate used to authenticate the server.</param>
  /// <param name="clientCertificateRequired">A `System.Boolean` value that specifies whether the client is asked for a certificate for authentication. Note that this is only a request -- if no certificate is provided, the server still accepts the connection request.</param>
  /// <param name="checkCertificateRevocation">A `System.Boolean` value that specifies whether the certificate revocation list is checked during authentication.</param>
  /// <exception cref="T:System.ArgumentNullException">`serverCertificate` is `null`.</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed and left this object in an unusable state.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- Client authentication using this `System.Net.Security.SslStream` was tried previously. -or- Authentication is already in progress.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The `erload:System.Net.Security.SslStream.AuthenticateAsServer` method is not supported on Windows 95, Windows 98, or Windows Millennium.</exception>
  public void AuthenticateAsServer(X509Certificate serverCertificate, bool clientCertificateRequired, bool checkCertificateRevocation);

  /// <summary>Called by servers to authenticate the server and optionally the client in a client-server connection using the specified certificates, requirements and security protocol.</summary>
  /// <param name="serverCertificate">The X509Certificate used to authenticate the server.</param>
  /// <param name="clientCertificateRequired">A `System.Boolean` value that specifies whether the client is asked for a certificate for authentication. Note that this is only a request -- if no certificate is provided, the server still accepts the connection request.</param>
  /// <param name="enabledSslProtocols">The `System.Security.Authentication.SslProtocols` value that represents protocols used for authentication.</param>
  /// <param name="checkCertificateRevocation">A `System.Boolean` value that specifies whether the certificate revocation list is checked during authentication.</param>
  /// <exception cref="T:System.ArgumentNullException">`serverCertificate` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`enabledSslProtocols` is not a valid `System.Security.Authentication.SslProtocols` value.</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed and left this object in an unusable state.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- Client authentication using this `System.Net.Security.SslStream` was tried previously. -or- Authentication is already in progress.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The `erload:System.Net.Security.SslStream.AuthenticateAsServer` method is not supported on Windows 95, Windows 98, or Windows Millennium.</exception>
  public void AuthenticateAsServer(X509Certificate serverCertificate, bool clientCertificateRequired, SslProtocols enabledSslProtocols, bool checkCertificateRevocation);

  /// <summary>Called by servers to authenticate the server and optionally the client in a client-server connection as an asynchronous operation. The authentication process uses information returned by `optionsCallback`.</summary>
  /// <param name="optionsCallback">The callback delegate.</param>
  /// <param name="state">The state object to pass to `optionsCallback` when the callback is invoked.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentNullException">Either `System.Net.Security.SslServerAuthenticationOptions.ServerCertificateSelectionCallback` or `System.Net.Security.SslServerAuthenticationOptions.ServerCertificate` or `System.Net.Security.SslServerAuthenticationOptions.ServerCertificateContext` is `null` and `System.Net.Security.LocalCertificateSelectionCallback` is not set in the `SslStream` constructor.</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed and left this object in an unusable state.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- Client authentication using this `System.Net.Security.SslStream` was tried previously. -or- Authentication is already in progress.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task AuthenticateAsServerAsync(ServerOptionsSelectionCallback optionsCallback, object state, CancellationToken cancellationToken = default);

  /// <summary>Authenticates the server and optionally the client in a client-server connection as an asynchronous operation. The authentication process uses information specified in the `sslServerAuthenticationOptions` property bag.</summary>
  /// <param name="sslServerAuthenticationOptions">The property bag for the SSL connection.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentNullException">Either `System.Net.Security.SslServerAuthenticationOptions.ServerCertificateSelectionCallback` or `System.Net.Security.SslServerAuthenticationOptions.ServerCertificate` or `System.Net.Security.SslServerAuthenticationOptions.ServerCertificateContext` is `null` and `System.Net.Security.LocalCertificateSelectionCallback` is not set in the `SslStream` constructor.</exception>
  /// <exception cref="T:System.ArgumentNullException">`sslServerAuthenticationOptions` is `null`.</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed and left this object in an unusable state.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- Client authentication using this `System.Net.Security.SslStream` was tried previously. -or- Authentication is already in progress.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task AuthenticateAsServerAsync(SslServerAuthenticationOptions sslServerAuthenticationOptions, CancellationToken cancellationToken = default);

  /// <summary>Called by servers to authenticate the server and optionally the client in a client-server connection using the specified certificate as an asynchronous operation.</summary>
  /// <param name="serverCertificate">The certificate used to authenticate the server.</param>
  /// <exception cref="T:System.ArgumentNullException">`serverCertificate` is `null`.</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed and left this object in an unusable state.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- Client authentication using this `System.Net.Security.SslStream` was tried previously. -or- Authentication is already in progress.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The `erload:System.Net.Security.SslStream.AuthenticateAsServerAsync` method is not supported on Windows 95, Windows 98, or Windows Millennium.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task AuthenticateAsServerAsync(X509Certificate serverCertificate);

  /// <summary>Called by servers to authenticate the server and optionally the client in a client-server connection using the specified certificates, requirements and security protocol as an asynchronous operation.</summary>
  /// <param name="serverCertificate">The X509Certificate used to authenticate the server.</param>
  /// <param name="clientCertificateRequired">A `System.Boolean` value that specifies whether the client is asked for a certificate for authentication. Note that this is only a request -- if no certificate is provided, the server still accepts the connection request.</param>
  /// <param name="checkCertificateRevocation">A `System.Boolean` value that specifies whether the certificate revocation list is checked during authentication.</param>
  /// <exception cref="T:System.ArgumentNullException">`serverCertificate` is `null`.</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed and left this object in an unusable state.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- Client authentication using this `System.Net.Security.SslStream` was tried previously. -or- Authentication is already in progress.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task AuthenticateAsServerAsync(X509Certificate serverCertificate, bool clientCertificateRequired, bool checkCertificateRevocation);

  /// <summary>Called by servers to authenticate the server and optionally the client in a client-server connection using the specified certificates, requirements and security protocol as an asynchronous operation.</summary>
  /// <param name="serverCertificate">The X509Certificate used to authenticate the server.</param>
  /// <param name="clientCertificateRequired">A `System.Boolean` value that specifies whether the client is asked for a certificate for authentication. Note that this is only a request -- if no certificate is provided, the server still accepts the connection request.</param>
  /// <param name="enabledSslProtocols">The `System.Security.Authentication.SslProtocols` value that represents protocols used for authentication.</param>
  /// <param name="checkCertificateRevocation">A `System.Boolean` value that specifies whether the certificate revocation list is checked during authentication.</param>
  /// <exception cref="T:System.ArgumentNullException">`serverCertificate` is `null`.</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed and left this object in an unusable state.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- Client authentication using this `System.Net.Security.SslStream` was tried previously. -or- Authentication is already in progress.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task AuthenticateAsServerAsync(X509Certificate serverCertificate, bool clientCertificateRequired, SslProtocols enabledSslProtocols, bool checkCertificateRevocation);

  /// <summary>Called by clients to begin an asynchronous operation to authenticate the server and optionally the client.</summary>
  /// <param name="targetHost">The name of the server that shares this `System.Net.Security.SslStream`.</param>
  /// <param name="asyncCallback">An `System.AsyncCallback` delegate that references the method to invoke when the authentication is complete.</param>
  /// <param name="asyncState">A user-defined object that contains information about the operation. This object is passed to the `asyncCallback` delegate when the operation completes.</param>
  /// <exception cref="T:System.ArgumentNullException">`targetHost` is `null`.</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed and left this object in an unusable state.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- Server authentication using this `System.Net.Security.SslStream` was tried previously. -or- Authentication is already in progress.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <returns>An `System.IAsyncResult` object that indicates the status of the asynchronous operation.</returns>
  public IAsyncResult BeginAuthenticateAsClient(string targetHost, AsyncCallback asyncCallback, object asyncState);

  /// <summary>Called by clients to begin an asynchronous operation to authenticate the server and optionally the client using the specified certificates and the system default security protocol.</summary>
  /// <param name="targetHost">The name of the server that shares this `System.Net.Security.SslStream`.</param>
  /// <param name="clientCertificates">The `System.Security.Cryptography.X509Certificates.X509CertificateCollection` containing client certificates.</param>
  /// <param name="checkCertificateRevocation">A `System.Boolean` value that specifies whether the certificate revocation list is checked during authentication.</param>
  /// <param name="asyncCallback">An `System.AsyncCallback` delegate that references the method to invoke when the authentication is complete.</param>
  /// <param name="asyncState">A user-defined object that contains information about the operation. This object is passed to the `asyncCallback` delegate when the operation completes.</param>
  /// <exception cref="T:System.ArgumentNullException">`targetHost` is `null`.</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed and left this object in an unusable state.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- Server authentication using this `System.Net.Security.SslStream` was tried previously. -or- Authentication is already in progress.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <returns>An `System.IAsyncResult` object that indicates the status of the asynchronous operation.</returns>
  public IAsyncResult BeginAuthenticateAsClient(string targetHost, X509CertificateCollection clientCertificates, bool checkCertificateRevocation, AsyncCallback asyncCallback, object asyncState);

  /// <summary>Called by clients to begin an asynchronous operation to authenticate the server and optionally the client using the specified certificates and security protocol.</summary>
  /// <param name="targetHost">The name of the server that shares this `System.Net.Security.SslStream`.</param>
  /// <param name="clientCertificates">The `System.Security.Cryptography.X509Certificates.X509CertificateCollection` containing client certificates.</param>
  /// <param name="enabledSslProtocols">The `System.Security.Authentication.SslProtocols` value that represents protocols used for authentication.</param>
  /// <param name="checkCertificateRevocation">A `System.Boolean` value that specifies whether the certificate revocation list is checked during authentication.</param>
  /// <param name="asyncCallback">An `System.AsyncCallback` delegate that references the method to invoke when the authentication is complete.</param>
  /// <param name="asyncState">A user-defined object that contains information about the operation. This object is passed to the `asyncCallback` delegate when the operation completes.</param>
  /// <exception cref="T:System.ArgumentNullException">`targetHost` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`enabledSslProtocols` is not a valid `System.Security.Authentication.SslProtocols` value.</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed and left this object in an unusable state.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- Server authentication using this `System.Net.Security.SslStream` was tried previously. -or- Authentication is already in progress.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <returns>An `System.IAsyncResult` object that indicates the status of the asynchronous operation.</returns>
  public IAsyncResult BeginAuthenticateAsClient(string targetHost, X509CertificateCollection clientCertificates, SslProtocols enabledSslProtocols, bool checkCertificateRevocation, AsyncCallback asyncCallback, object asyncState);

  /// <summary>Called by servers to begin an asynchronous operation to authenticate the client and optionally the server in a client-server connection.</summary>
  /// <param name="serverCertificate">The X509Certificate used to authenticate the server.</param>
  /// <param name="asyncCallback">An `System.AsyncCallback` delegate that references the method to invoke when the authentication is complete.</param>
  /// <param name="asyncState">A user-defined object that contains information about the operation. This object is passed to the `asyncCallback` delegate when the operation completes.</param>
  /// <exception cref="T:System.ArgumentNullException">`serverCertificate` is `null`.</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed and left this object in an unusable state.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- Client authentication using this `System.Net.Security.SslStream` was tried previously. -or- Authentication is already in progress.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The `erload:System.Net.Security.SslStream.BeginAuthenticateAsServer` method is not supported on Windows 95, Windows 98, or Windows Millennium.</exception>
  /// <returns>An `System.IAsyncResult` object indicating the status of the asynchronous operation.</returns>
  public IAsyncResult BeginAuthenticateAsServer(X509Certificate serverCertificate, AsyncCallback asyncCallback, object asyncState);

  /// <summary>Called by servers to begin an asynchronous operation to authenticate the server and optionally the client using the specified certificates and requirements, and the system default security protocol.</summary>
  /// <param name="serverCertificate">The X509Certificate used to authenticate the server.</param>
  /// <param name="clientCertificateRequired">A `System.Boolean` value that specifies whether the client is asked for a certificate for authentication. Note that this is only a request -- if no certificate is provided, the server still accepts the connection request.</param>
  /// <param name="checkCertificateRevocation">A `System.Boolean` value that specifies whether the certificate revocation list is checked during authentication.</param>
  /// <param name="asyncCallback">An `System.AsyncCallback` delegate that references the method to invoke when the authentication is complete.</param>
  /// <param name="asyncState">A user-defined object that contains information about the operation. This object is passed to the `asyncCallback` delegate when the operation completes.</param>
  /// <exception cref="T:System.ArgumentNullException">`serverCertificate` is `null`.</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed and left this object in an unusable state.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- Server authentication using this `System.Net.Security.SslStream` was tried previously. -or- Authentication is already in progress.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The `erload:System.Net.Security.SslStream.BeginAuthenticateAsServer` method is not supported on Windows 95, Windows 98, or Windows Millennium.</exception>
  /// <returns>An `System.IAsyncResult` object that indicates the status of the asynchronous operation.</returns>
  public IAsyncResult BeginAuthenticateAsServer(X509Certificate serverCertificate, bool clientCertificateRequired, bool checkCertificateRevocation, AsyncCallback asyncCallback, object asyncState);

  /// <summary>Called by servers to begin an asynchronous operation to authenticate the server and optionally the client using the specified certificates, requirements and security protocol.</summary>
  /// <param name="serverCertificate">The X509Certificate used to authenticate the server.</param>
  /// <param name="clientCertificateRequired">A `System.Boolean` value that specifies whether the client is asked for a certificate for authentication. Note that this is only a request -- if no certificate is provided, the server still accepts the connection request.</param>
  /// <param name="enabledSslProtocols">The `System.Security.Authentication.SslProtocols` value that represents protocols used for authentication.</param>
  /// <param name="checkCertificateRevocation">A `System.Boolean` value that specifies whether the certificate revocation list is checked during authentication.</param>
  /// <param name="asyncCallback">An `System.AsyncCallback` delegate that references the method to invoke when the authentication is complete.</param>
  /// <param name="asyncState">A user-defined object that contains information about the operation. This object is passed to the `asyncCallback` delegate when the operation completes.</param>
  /// <exception cref="T:System.ArgumentNullException">`serverCertificate` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`enabledSslProtocols` is not a valid `System.Security.Authentication.SslProtocols` value.</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed and left this object in an unusable state.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- Server authentication using this `System.Net.Security.SslStream` was tried previously. -or- Authentication is already in progress.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The `erload:System.Net.Security.SslStream.BeginAuthenticateAsServer` method is not supported on Windows 95, Windows 98, or Windows Millennium.</exception>
  /// <returns>An `System.IAsyncResult` object that indicates the status of the asynchronous operation.</returns>
  public IAsyncResult BeginAuthenticateAsServer(X509Certificate serverCertificate, bool clientCertificateRequired, SslProtocols enabledSslProtocols, bool checkCertificateRevocation, AsyncCallback asyncCallback, object asyncState);

  /// <summary>Begins an asynchronous read operation that reads data from the stream and stores it in the specified array.</summary>
  /// <param name="buffer">A `System.Byte` array that receives the bytes read from the stream.</param>
  /// <param name="offset">The zero-based location in `buffer` at which to begin storing the data read from this stream.</param>
  /// <param name="count">The maximum number of bytes to read from the stream.</param>
  /// <param name="asyncCallback">An `System.AsyncCallback` delegate that references the method to invoke when the read operation is complete.</param>
  /// <param name="asyncState">A user-defined object that contains information about the read operation. This object is passed to the `asyncCallback` delegate when the operation completes.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`offset` is less than zero. -or- `offset` is greater than the length of `buffer`. -or- `offset` + count is greater than the length of `buffer`.</exception>
  /// <exception cref="T:System.IO.IOException">The read operation failed. -or- Encryption is in use, but the data could not be decrypted.</exception>
  /// <exception cref="T:System.NotSupportedException">There is already a read operation in progress.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has not occurred.</exception>
  /// <returns>An `System.IAsyncResult` object that indicates the status of the asynchronous operation.</returns>
  public IAsyncResult BeginRead(byte[] buffer, int offset, int count, AsyncCallback asyncCallback, object asyncState);

  /// <summary>Begins an asynchronous write operation that writes `System.Byte`s from the specified buffer to the stream.</summary>
  /// <param name="buffer">A `System.Byte` array that supplies the bytes to be written to the stream.</param>
  /// <param name="offset">The zero-based location in `buffer` at which to begin reading bytes to be written to the stream.</param>
  /// <param name="count">An `System.Int32` value that specifies the number of bytes to read from `buffer`.</param>
  /// <param name="asyncCallback">An `System.AsyncCallback` delegate that references the method to invoke when the write operation is complete.</param>
  /// <param name="asyncState">A user-defined object that contains information about the write operation. This object is passed to the `asyncCallback` delegate when the operation completes.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`offset` is less than zero. -or- `offset` is greater than the length of `buffer`. -or- `offset` + count is greater than the length of `buffer`.</exception>
  /// <exception cref="T:System.IO.IOException">The write operation failed.</exception>
  /// <exception cref="T:System.NotSupportedException">There is already a write operation in progress.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has not occurred.</exception>
  /// <returns>An `System.IAsyncResult` object indicating the status of the asynchronous operation.</returns>
  public IAsyncResult BeginWrite(byte[] buffer, int offset, int count, AsyncCallback asyncCallback, object asyncState);

  /// <summary>Asynchronously releases the unmanaged and managed resources used by the `System.Net.Security.SslStream`.</summary>
  /// <returns>A task that represents the asynchronous dispose operation.</returns>
  public ValueTask DisposeAsync();

  /// <summary>Ends a pending asynchronous server authentication operation started with a previous call to `erload:System.Net.Security.SslStream.BeginAuthenticateAsClient`.</summary>
  /// <param name="asyncResult">An `System.IAsyncResult` instance returned by a call to `erload:System.Net.Security.SslStream.BeginAuthenticateAsClient`.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`asyncResult` was not created by a call to `erload:System.Net.Security.SslStream.BeginAuthenticateAsClient`.</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed and left this object in an unusable state.</exception>
  /// <exception cref="T:System.InvalidOperationException">There is no pending server authentication to complete.</exception>
  public void EndAuthenticateAsClient(IAsyncResult asyncResult);

  /// <summary>Ends a pending asynchronous client authentication operation started with a previous call to `erload:System.Net.Security.SslStream.BeginAuthenticateAsClient`.</summary>
  /// <param name="asyncResult">An `System.IAsyncResult` instance returned by a call to `erload:System.Net.Security.SslStream.BeginAuthenticateAsClient`.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`asyncResult` was not created by a call to `erload:System.Net.Security.SslStream.BeginAuthenticateAsClient`.</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed and left this object in an unusable state.</exception>
  /// <exception cref="T:System.InvalidOperationException">There is no pending client authentication to complete.</exception>
  public void EndAuthenticateAsServer(IAsyncResult asyncResult);

  /// <summary>Ends an asynchronous read operation started with a previous call to `System.Net.Security.SslStream.BeginRead(System.Byte[],System.Int32,System.Int32,System.AsyncCallback,System.Object)`.</summary>
  /// <param name="asyncResult">An `System.IAsyncResult` instance returned by a call to `System.Net.Security.SslStream.BeginRead(System.Byte[],System.Int32,System.Int32,System.AsyncCallback,System.Object)`.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`asyncResult` was not created by a call to `System.Net.Security.SslStream.BeginRead(System.Byte[],System.Int32,System.Int32,System.AsyncCallback,System.Object)`.</exception>
  /// <exception cref="T:System.InvalidOperationException">There is no pending read operation to complete. -or- Authentication has not occurred.</exception>
  /// <exception cref="T:System.IO.IOException">The read operation failed.</exception>
  /// <returns>A `System.Int32` value that specifies the number of bytes read from the underlying stream.</returns>
  public int EndRead(IAsyncResult asyncResult);

  /// <summary>Ends an asynchronous write operation started with a previous call to `System.Net.Security.SslStream.BeginWrite(System.Byte[],System.Int32,System.Int32,System.AsyncCallback,System.Object)`.</summary>
  /// <param name="asyncResult">An `System.IAsyncResult` instance returned by a call to `System.Net.Security.SslStream.BeginWrite(System.Byte[],System.Int32,System.Int32,System.AsyncCallback,System.Object)`.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`asyncResult` was not created by a call to `System.Net.Security.SslStream.BeginWrite(System.Byte[],System.Int32,System.Int32,System.AsyncCallback,System.Object)`.</exception>
  /// <exception cref="T:System.InvalidOperationException">There is no pending write operation to complete. -or- Authentication has not occurred.</exception>
  /// <exception cref="T:System.IO.IOException">The write operation failed.</exception>
  public void EndWrite(IAsyncResult asyncResult);

  /// <summary>Causes any buffered data to be written to the underlying device.</summary>
  public void Flush();

  /// <summary>Asynchronously writes any buffered data to the underlying device.</summary>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous flush operation.</returns>
  public Task FlushAsync(CancellationToken cancellationToken);

  /// <summary>Negotiates the client certificate on the authenticated connection.</summary>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task NegotiateClientCertificateAsync(CancellationToken cancellationToken = default);

  /// <summary>Reads data from this stream and stores it in the specified array.</summary>
  /// <param name="buffer">A `System.Byte` array that receives the bytes read from this stream.</param>
  /// <param name="offset">A `System.Int32` that contains the zero-based location in `buffer` at which to begin storing the data read from this stream.</param>
  /// <param name="count">A `System.Int32` that contains the maximum number of bytes to read from this stream.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`offset` is less than zero. -or- `offset` is greater than the length of `buffer`. -or- `offset` + count is greater than the length of `buffer`.</exception>
  /// <exception cref="T:System.IO.IOException">The read operation failed. Check the inner exception, if present to determine the cause of the failure.</exception>
  /// <exception cref="T:System.NotSupportedException">There is already a read operation in progress.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has not occurred.</exception>
  /// <returns>A `System.Int32` value that specifies the number of bytes read. When there is no more data to be read, returns 0.</returns>
  public int Read(byte[] buffer, int offset, int count);

  /// <summary>Call `Read(buffer)` to obtain a `int` value.</summary>
  public int Read(Span<byte> buffer);

  /// <summary>Asynchronously reads data from this stream and stores it in the specified range of a byte array.</summary>
  /// <param name="buffer">The buffer that receives the bytes read from this stream.</param>
  /// <param name="offset">The zero-based location in `buffer` at which to begin storing the data read from this stream.</param>
  /// <param name="count">The maximum number of bytes to read from this stream.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is less than 0. -or- `count` is less than 0. -or- `count` is greater than the length of `buffer` minus `offset`.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has not occurred.</exception>
  /// <exception cref="T:System.IO.IOException">The read operation failed. Check the inner exception, if it is present, to determine the cause of the failure.</exception>
  /// <exception cref="T:System.NotSupportedException">There is already a read operation in progress.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous read operation. The value of its `System.Threading.Tasks.Task.Result` property contains the total number of bytes read into `buffer`. When there is no more data to be read, returns 0.</returns>
  public Task<int> ReadAsync(byte[] buffer, int offset, int count, CancellationToken cancellationToken);

  /// <summary>Asynchronously reads data from this stream and stores it in the specified memory range.</summary>
  /// <param name="buffer">The buffer that receives the bytes read from this stream.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.InvalidOperationException">Authentication has not occurred.</exception>
  /// <exception cref="T:System.IO.IOException">The read operation failed. Check the inner exception, if it is present, to determine the cause of the failure.</exception>
  /// <exception cref="T:System.NotSupportedException">There is already a read operation in progress.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous read operation. The value of its `System.Threading.Tasks.ValueTask.Result` property contains the total number of bytes read into `buffer`. When there is no more data to be read, returns 0.</returns>
  public ValueTask<int> ReadAsync(Memory<byte> buffer, CancellationToken cancellationToken = default);

  /// <summary>Reads a byte from the `System.Net.Security.SslStream` and advances the position within the stream by one byte, or returns -1 if at the end of the stream.</summary>
  /// <exception cref="T:System.InvalidOperationException">Authentication has not occurred.</exception>
  /// <exception cref="T:System.IO.IOException">The read operation failed. Check the inner exception, if present to determine the cause of the failure.</exception>
  /// <exception cref="T:System.NotSupportedException">There is already a read operation in progress.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <returns>The unsigned byte cast to an `System.Int32`, or -1 if at the end of the stream.</returns>
  public int ReadByte();

  /// <summary>Throws a `System.NotSupportedException`.</summary>
  /// <param name="offset">This value is ignored.</param>
  /// <param name="origin">This value is ignored.</param>
  /// <exception cref="T:System.NotSupportedException">Seeking is not supported by `System.Net.Security.SslStream` objects.</exception>
  /// <returns>Always throws a `System.NotSupportedException`.</returns>
  public long Seek(long offset, SeekOrigin origin);

  /// <summary>Sets the length of the underlying stream.</summary>
  /// <param name="value">An `System.Int64` value that specifies the length of the stream.</param>
  public void SetLength(long value);

  /// <summary>Shuts down this SslStream.</summary>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task ShutdownAsync();

  /// <summary>Writes the specified data to this stream.</summary>
  /// <param name="buffer">A `System.Byte` array that supplies the bytes written to the stream.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.IO.IOException">The write operation failed.</exception>
  /// <exception cref="T:System.NotSupportedException">There is already a write operation in progress.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has not occurred.</exception>
  public void Write(byte[] buffer);

  /// <summary>Write the specified number of `System.Byte`s to the underlying stream using the specified buffer and offset.</summary>
  /// <param name="buffer">A `System.Byte` array that supplies the bytes written to the stream.</param>
  /// <param name="offset">A `System.Int32` that contains the zero-based location in `buffer` at which to begin reading bytes to be written to the stream.</param>
  /// <param name="count">A `System.Int32` that contains the number of bytes to read from `buffer`.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`offset` is less than zero. -or- `offset` is greater than the length of `buffer`. -or- `offset` + count is greater than the length of `buffer`.</exception>
  /// <exception cref="T:System.IO.IOException">The write operation failed.</exception>
  /// <exception cref="T:System.NotSupportedException">There is already a write operation in progress.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has not occurred.</exception>
  public void Write(byte[] buffer, int offset, int count);

  /// <summary>Call `Write(buffer)`.</summary>
  public void Write(ReadOnlySpan<byte> buffer);

  /// <summary>Asynchronously writes data to the underlying stream from the specified range of a byte array.</summary>
  /// <param name="buffer">The data to write to the underlying stream.</param>
  /// <param name="offset">The location in `buffer` from which to start writing data.</param>
  /// <param name="count">The number of bytes to write to the underlying stream.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is less than 0. -or- `count` is less than 0. -or- `count` is greater than the length of `buffer` minus `offset`.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has not occurred.</exception>
  /// <exception cref="T:System.IO.IOException">The write operation failed.</exception>
  /// <exception cref="T:System.NotSupportedException">There is already a write operation in progress.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteAsync(byte[] buffer, int offset, int count, CancellationToken cancellationToken);

  /// <summary>Asynchronously writes data to the underlying stream from a read-only byte memory range.</summary>
  /// <param name="buffer">The data to write to the underlying stream.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.InvalidOperationException">Authentication has not occurred.</exception>
  /// <exception cref="T:System.IO.IOException">The write operation failed.</exception>
  /// <exception cref="T:System.NotSupportedException">There is already a write operation in progress.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public ValueTask WriteAsync(ReadOnlyMemory<byte> buffer, CancellationToken cancellationToken = default);

  /// <summary>Call `WriteByte(value)`.</summary>
  public void WriteByte(byte value);
}
