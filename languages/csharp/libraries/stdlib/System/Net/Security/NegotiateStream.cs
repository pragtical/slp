using System.Net.Security;

/// <summary>Provides a stream that uses the Negotiate security protocol to authenticate the client, and optionally the server, in client-server communication.</summary>
public class NegotiateStream : AuthenticatedStream {

  /// <summary>Gets a `System.Boolean` value that indicates whether the underlying stream is readable.</summary>
  /// <returns>`true` if authentication has occurred and the underlying stream is readable; otherwise, `false`.</returns>
  public bool CanRead { get; }

  /// <summary>Gets a `System.Boolean` value that indicates whether the underlying stream is seekable.</summary>
  /// <returns>This property always returns `false`.</returns>
  public bool CanSeek { get; }

  /// <summary>Gets a `System.Boolean` value that indicates whether the underlying stream supports time-outs.</summary>
  /// <returns>`true` if the underlying stream supports time-outs; otherwise, `false`.</returns>
  public bool CanTimeout { get; }

  /// <summary>Gets a `System.Boolean` value that indicates whether the underlying stream is writable.</summary>
  /// <returns>`true` if authentication has occurred and the underlying stream is writable; otherwise, `false`.</returns>
  public bool CanWrite { get; }

  /// <summary>Gets a value that indicates how the server can use the client's credentials.</summary>
  /// <exception cref="T:System.InvalidOperationException">Authentication failed or has not occurred.</exception>
  /// <returns>One of the `System.Security.Principal.TokenImpersonationLevel` values.</returns>
  public TokenImpersonationLevel ImpersonationLevel { get; }

  /// <summary>Gets a `System.Boolean` value that indicates whether authentication was successful.</summary>
  /// <returns>`true` if successful authentication occurred; otherwise, `false`.</returns>
  public bool IsAuthenticated { get; }

  /// <summary>Gets a `System.Boolean` value that indicates whether this `System.Net.Security.NegotiateStream` uses data encryption.</summary>
  /// <returns>`true` if data is encrypted before being transmitted over the network and decrypted when it reaches the remote endpoint; otherwise, `false`.</returns>
  public bool IsEncrypted { get; }

  /// <summary>Gets a `System.Boolean` value that indicates whether both the server and the client have been authenticated.</summary>
  /// <returns>`true` if the server has been authenticated; otherwise, `false`.</returns>
  public bool IsMutuallyAuthenticated { get; }

  /// <summary>Gets a `System.Boolean` value that indicates whether the local side of the connection used by this `System.Net.Security.NegotiateStream` was authenticated as the server.</summary>
  /// <returns>`true` if the local endpoint was successfully authenticated as the server side of the authenticated connection; otherwise, `false`.</returns>
  public bool IsServer { get; }

  /// <summary>Gets a `System.Boolean` value that indicates whether the data sent using this stream is signed.</summary>
  /// <returns>`true` if the data is signed before being transmitted; otherwise, `false`.</returns>
  public bool IsSigned { get; }

  /// <summary>Gets the length of the underlying stream.</summary>
  /// <exception cref="T:System.NotSupportedException">Getting the value of this property is not supported when the underlying stream is a `System.Net.Sockets.NetworkStream`.</exception>
  /// <returns>A `System.Int64` that specifies the length of the underlying stream.</returns>
  public long Length { get; }

  /// <summary>Gets or sets the current position in the underlying stream.</summary>
  /// <exception cref="T:System.NotSupportedException">Setting this property is not supported. -or- Getting the value of this property is not supported when the underlying stream is a `System.Net.Sockets.NetworkStream`.</exception>
  /// <returns>A `System.Int64` that specifies the current position in the underlying stream.</returns>
  public long Position { get; set; }

  /// <summary>Gets or sets the amount of time a read operation blocks waiting for data.</summary>
  /// <returns>A `System.Int32` that specifies the amount of time that will elapse before a read operation fails.</returns>
  public int ReadTimeout { get; set; }

  /// <summary>Gets information about the identity of the remote party sharing this authenticated stream.</summary>
  /// <exception cref="T:System.InvalidOperationException">Authentication failed or has not occurred.</exception>
  /// <returns>An `System.Security.Principal.IIdentity` object that describes the identity of the remote endpoint.</returns>
  public IIdentity RemoteIdentity { get; }

  /// <summary>Gets or sets the amount of time a write operation blocks waiting for data.</summary>
  /// <returns>A `System.Int32` that specifies the amount of time that will elapse before a write operation fails.</returns>
  public int WriteTimeout { get; set; }

  /// <summary>Initializes a new instance of the `System.Net.Security.NegotiateStream` class using the specified `System.IO.Stream`.</summary>
  /// <param name="innerStream">A `System.IO.Stream` object used by the `System.Net.Security.NegotiateStream` for sending and receiving data.</param>
  public NegotiateStream(Stream innerStream);

  /// <summary>Initializes a new instance of the `System.Net.Security.NegotiateStream` class using the specified `System.IO.Stream` and stream closure behavior.</summary>
  /// <param name="innerStream">A `System.IO.Stream` object used by the `System.Net.Security.NegotiateStream` for sending and receiving data.</param>
  /// <param name="leaveInnerStreamOpen">`true` to indicate that closing this `System.Net.Security.NegotiateStream` has no effect on `innerStream`; `false` to indicate that closing this `System.Net.Security.NegotiateStream` also closes `innerStream`.</param>
  /// <exception cref="T:System.ArgumentNullException">`innerStream` is `null`. -or- `innerStream` is equal to `System.IO.Stream.Null`.</exception>
  public NegotiateStream(Stream innerStream, bool leaveInnerStreamOpen);

  /// <summary>Called by clients to authenticate the client, and optionally the server, in a client-server connection.</summary>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.Security.Authentication.InvalidCredentialException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- This stream was used previously to attempt authentication as the server. You cannot use the stream to retry authentication as the client.</exception>
  public void AuthenticateAsClient();

  /// <summary>Called by clients to authenticate the client, and optionally the server, in a client-server connection. The authentication process uses the specified client credential and the channel binding.</summary>
  /// <param name="credential">The `System.Net.NetworkCredential` that is used to establish the identity of the client.</param>
  /// <param name="binding">The `System.Security.Authentication.ExtendedProtection.ChannelBinding` that is used for extended protection.</param>
  /// <param name="targetName">The Service Principal Name (SPN) that uniquely identifies the server to authenticate.</param>
  /// <exception cref="T:System.ArgumentNullException">`targetName` is `null`. -or- `credential` is `null`.</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.Security.Authentication.InvalidCredentialException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- This stream was used previously to attempt authentication as the server. You cannot use the stream to retry authentication as the client.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  public void AuthenticateAsClient(NetworkCredential credential, ChannelBinding binding, string targetName);

  /// <summary>Called by clients to authenticate the client, and optionally the server, in a client-server connection. The authentication process uses the specified credential, authentication options, and channel binding.</summary>
  /// <param name="credential">The `System.Net.NetworkCredential` that is used to establish the identity of the client.</param>
  /// <param name="binding">The `System.Security.Authentication.ExtendedProtection.ChannelBinding` that is used for extended protection.</param>
  /// <param name="targetName">The Service Principal Name (SPN) that uniquely identifies the server to authenticate.</param>
  /// <param name="requiredProtectionLevel">One of the `System.Net.Security.ProtectionLevel` values, indicating the security services for the stream.</param>
  /// <param name="allowedImpersonationLevel">One of the `System.Security.Principal.TokenImpersonationLevel` values, indicating how the server can use the client's credentials to access resources.</param>
  /// <exception cref="T:System.ArgumentNullException">`targetName` is `null`. -or- `credential` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`allowedImpersonationLevel` is not a valid value.</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.Security.Authentication.InvalidCredentialException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- This stream was used previously to attempt authentication as the server. You cannot use the stream to retry authentication as the client.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  public void AuthenticateAsClient(NetworkCredential credential, ChannelBinding binding, string targetName, ProtectionLevel requiredProtectionLevel, TokenImpersonationLevel allowedImpersonationLevel);

  /// <summary>Called by clients to authenticate the client, and optionally the server, in a client-server connection. The authentication process uses the specified client credential.</summary>
  /// <param name="credential">The `System.Net.NetworkCredential` that is used to establish the identity of the client.</param>
  /// <param name="targetName">The Service Principal Name (SPN) that uniquely identifies the server to authenticate.</param>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.Security.Authentication.InvalidCredentialException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- This stream was used previously to attempt authentication as the server. You cannot use the stream to retry authentication as the client.</exception>
  /// <exception cref="T:System.ArgumentNullException">`targetName` is `null`.</exception>
  public void AuthenticateAsClient(NetworkCredential credential, string targetName);

  /// <summary>Called by clients to authenticate the client, and optionally the server, in a client-server connection. The authentication process uses the specified credentials and authentication options.</summary>
  /// <param name="credential">The `System.Net.NetworkCredential` that is used to establish the identity of the client.</param>
  /// <param name="targetName">The Service Principal Name (SPN) that uniquely identifies the server to authenticate.</param>
  /// <param name="requiredProtectionLevel">One of the `System.Net.Security.ProtectionLevel` values, indicating the security services for the stream.</param>
  /// <param name="allowedImpersonationLevel">One of the `System.Security.Principal.TokenImpersonationLevel` values, indicating how the server can use the client's credentials to access resources.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`allowedImpersonationLevel` is not a valid value.</exception>
  /// <exception cref="T:System.ArgumentNullException">`targetName` is null.</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.Security.Authentication.InvalidCredentialException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- This stream was used previously to attempt authentication as the server. You cannot use the stream to retry authentication as the client.</exception>
  public void AuthenticateAsClient(NetworkCredential credential, string targetName, ProtectionLevel requiredProtectionLevel, TokenImpersonationLevel allowedImpersonationLevel);

  /// <summary>Called by clients to authenticate the client, and optionally the server, in a client-server connection as an asynchronous operation.</summary>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.Security.Authentication.InvalidCredentialException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- This stream was used previously to attempt authentication as the server. You cannot use the stream to retry authentication as the client.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task AuthenticateAsClientAsync();

  /// <summary>Called by clients to authenticate the client, and optionally the server, in a client-server connection as an asynchronous operation. The authentication process uses the specified client credential and the channel binding.</summary>
  /// <param name="credential">The `System.Net.NetworkCredential` that is used to establish the identity of the client.</param>
  /// <param name="binding">The `System.Security.Authentication.ExtendedProtection.ChannelBinding` that is used for extended protection.</param>
  /// <param name="targetName">The Service Principal Name (SPN) that uniquely identifies the server to authenticate.</param>
  /// <exception cref="T:System.ArgumentNullException">`targetName` is `null`. -or- `credential` is `null`.</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.Security.Authentication.InvalidCredentialException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- This stream was used previously to attempt authentication as the server. You cannot use the stream to retry authentication as the client.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task AuthenticateAsClientAsync(NetworkCredential credential, ChannelBinding binding, string targetName);

  /// <summary>Called by clients to authenticate the client, and optionally the server, in a client-server connection as an asynchronous operation. The authentication process uses the specified credential, authentication options, and channel binding.</summary>
  /// <param name="credential">The `System.Net.NetworkCredential` that is used to establish the identity of the client.</param>
  /// <param name="binding">The `System.Security.Authentication.ExtendedProtection.ChannelBinding` that is used for extended protection.</param>
  /// <param name="targetName">The Service Principal Name (SPN) that uniquely identifies the server to authenticate.</param>
  /// <param name="requiredProtectionLevel">One of the `System.Net.Security.ProtectionLevel` values, indicating the security services for the stream.</param>
  /// <param name="allowedImpersonationLevel">One of the `System.Security.Principal.TokenImpersonationLevel` values, indicating how the server can use the client's credentials to access resources.</param>
  /// <exception cref="T:System.ArgumentNullException">`targetName` is `null`. -or- `credential` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`allowedImpersonationLevel` is not a valid value.</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.Security.Authentication.InvalidCredentialException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- This stream was used previously to attempt authentication as the server. You cannot use the stream to retry authentication as the client.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task AuthenticateAsClientAsync(NetworkCredential credential, ChannelBinding binding, string targetName, ProtectionLevel requiredProtectionLevel, TokenImpersonationLevel allowedImpersonationLevel);

  /// <summary>Called by clients to authenticate the client, and optionally the server, in a client-server connection as an asynchronous operation. The authentication process uses the specified client credential.</summary>
  /// <param name="credential">The `System.Net.NetworkCredential` that is used to establish the identity of the client.</param>
  /// <param name="targetName">The Service Principal Name (SPN) that uniquely identifies the server to authenticate.</param>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.Security.Authentication.InvalidCredentialException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- This stream was used previously to attempt authentication as the server. You cannot use the stream to retry authentication as the client.</exception>
  /// <exception cref="T:System.ArgumentNullException">`targetName` is `null`.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task AuthenticateAsClientAsync(NetworkCredential credential, string targetName);

  /// <summary>Called by clients to authenticate the client, and optionally the server, in a client-server connection as an asynchronous operation. The authentication process uses the specified credentials and authentication options.</summary>
  /// <param name="credential">The `System.Net.NetworkCredential` that is used to establish the identity of the client.</param>
  /// <param name="targetName">The Service Principal Name (SPN) that uniquely identifies the server to authenticate.</param>
  /// <param name="requiredProtectionLevel">One of the `System.Net.Security.ProtectionLevel` values, indicating the security services for the stream.</param>
  /// <param name="allowedImpersonationLevel">One of the `System.Security.Principal.TokenImpersonationLevel` values, indicating how the server can use the client's credentials to access resources.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`allowedImpersonationLevel` is not a valid value.</exception>
  /// <exception cref="T:System.ArgumentNullException">`targetName` is null.</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.Security.Authentication.InvalidCredentialException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- This stream was used previously to attempt authentication as the server. You cannot use the stream to retry authentication as the client.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task AuthenticateAsClientAsync(NetworkCredential credential, string targetName, ProtectionLevel requiredProtectionLevel, TokenImpersonationLevel allowedImpersonationLevel);

  /// <summary>Called by servers to authenticate the client, and optionally the server, in a client-server connection.</summary>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.Security.Authentication.InvalidCredentialException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.NotSupportedException">Windows 95 and Windows 98 are not supported.</exception>
  public void AuthenticateAsServer();

  /// <summary>Called by servers to authenticate the client, and optionally the server, in a client-server connection. The authentication process uses the specified server credentials and authentication options.</summary>
  /// <param name="credential">The `System.Net.NetworkCredential` that is used to establish the identity of the server.</param>
  /// <param name="requiredProtectionLevel">One of the `System.Net.Security.ProtectionLevel` values, indicating the security services for the stream.</param>
  /// <param name="requiredImpersonationLevel">One of the `System.Security.Principal.TokenImpersonationLevel` values, indicating how the server can use the client's credentials to access resources.</param>
  /// <exception cref="T:System.ArgumentNullException">`credential` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`requiredImpersonationLevel` must be `System.Security.Principal.TokenImpersonationLevel.Identification`, `System.Security.Principal.TokenImpersonationLevel.Impersonation`, or `System.Security.Principal.TokenImpersonationLevel.Delegation`,</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed. You can use this object to try to r-authenticate.</exception>
  /// <exception cref="T:System.Security.Authentication.InvalidCredentialException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- This stream was used previously to attempt authentication as the client. You cannot use the stream to retry authentication as the server.</exception>
  /// <exception cref="T:System.NotSupportedException">Windows 95 and Windows 98 are not supported.</exception>
  public void AuthenticateAsServer(NetworkCredential credential, ProtectionLevel requiredProtectionLevel, TokenImpersonationLevel requiredImpersonationLevel);

  /// <summary>Called by servers to authenticate the client, and optionally the server, in a client-server connection. The authentication process uses the specified server credentials, authentication options, and extended protection policy.</summary>
  /// <param name="credential">The `System.Net.NetworkCredential` that is used to establish the identity of the client.</param>
  /// <param name="policy">The `System.Security.Authentication.ExtendedProtection.ExtendedProtectionPolicy` that is used for extended protection.</param>
  /// <param name="requiredProtectionLevel">One of the `System.Net.Security.ProtectionLevel` values, indicating the security services for the stream.</param>
  /// <param name="requiredImpersonationLevel">One of the `System.Security.Principal.TokenImpersonationLevel` values, indicating how the server can use the client's credentials to access resources.</param>
  /// <exception cref="T:System.ArgumentException">The `System.Security.Authentication.ExtendedProtection.ExtendedProtectionPolicy.CustomChannelBinding` and `System.Security.Authentication.ExtendedProtection.ExtendedProtectionPolicy.CustomServiceNames` on the extended protection policy passed in the `policy` parameter are both `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`credential` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`requiredImpersonationLevel` must be `System.Security.Principal.TokenImpersonationLevel.Identification`, `System.Security.Principal.TokenImpersonationLevel.Impersonation`, or `System.Security.Principal.TokenImpersonationLevel.Delegation`,</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed. You can use this object to try to r-authenticate.</exception>
  /// <exception cref="T:System.Security.Authentication.InvalidCredentialException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- This stream was used previously to attempt authentication as the client. You cannot use the stream to retry authentication as the server.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The `policy` parameter was set to `System.Security.Authentication.ExtendedProtection.PolicyEnforcement.Always` on a platform that does not support extended protection.</exception>
  /// <exception cref="T:System.NotSupportedException">Windows 95 and Windows 98 are not supported.</exception>
  public void AuthenticateAsServer(NetworkCredential credential, ExtendedProtectionPolicy policy, ProtectionLevel requiredProtectionLevel, TokenImpersonationLevel requiredImpersonationLevel);

  /// <summary>Called by servers to authenticate the client, and optionally the server, in a client-server connection. The authentication process uses the specified extended protection policy.</summary>
  /// <param name="policy">The `System.Security.Authentication.ExtendedProtection.ExtendedProtectionPolicy` that is used for extended protection.</param>
  /// <exception cref="T:System.ArgumentException">The `System.Security.Authentication.ExtendedProtection.ExtendedProtectionPolicy.CustomChannelBinding` and `System.Security.Authentication.ExtendedProtection.ExtendedProtectionPolicy.CustomServiceNames` on the extended protection policy passed in the `policy` parameter are both `null`.</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.Security.Authentication.InvalidCredentialException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The `policy` parameter was set to `System.Security.Authentication.ExtendedProtection.PolicyEnforcement.Always` on a platform that does not support extended protection.</exception>
  /// <exception cref="T:System.NotSupportedException">Windows 95 and Windows 98 are not supported.</exception>
  public void AuthenticateAsServer(ExtendedProtectionPolicy policy);

  /// <summary>Called by servers to authenticate the client, and optionally the server, in a client-server connection as an asynchronous operation.</summary>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.Security.Authentication.InvalidCredentialException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.NotSupportedException">Windows 95 and Windows 98 are not supported.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task AuthenticateAsServerAsync();

  /// <summary>Called by servers to authenticate the client, and optionally the server, in a client-server connection as an asynchronous operation. The authentication process uses the specified server credentials and authentication options.</summary>
  /// <param name="credential">The `System.Net.NetworkCredential` that is used to establish the identity of the server.</param>
  /// <param name="requiredProtectionLevel">One of the `System.Net.Security.ProtectionLevel` values, indicating the security services for the stream.</param>
  /// <param name="requiredImpersonationLevel">One of the `System.Security.Principal.TokenImpersonationLevel` values, indicating how the server can use the client's credentials to access resources.</param>
  /// <exception cref="T:System.ArgumentNullException">`credential` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`requiredImpersonationLevel` must be `System.Security.Principal.TokenImpersonationLevel.Identification`, `System.Security.Principal.TokenImpersonationLevel.Impersonation`, or `System.Security.Principal.TokenImpersonationLevel.Delegation`,</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed. You can use this object to try to r-authenticate.</exception>
  /// <exception cref="T:System.Security.Authentication.InvalidCredentialException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- This stream was used previously to attempt authentication as the client. You cannot use the stream to retry authentication as the server.</exception>
  /// <exception cref="T:System.NotSupportedException">Windows 95 and Windows 98 are not supported.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task AuthenticateAsServerAsync(NetworkCredential credential, ProtectionLevel requiredProtectionLevel, TokenImpersonationLevel requiredImpersonationLevel);

  /// <summary>Called by servers to authenticate the client, and optionally the server, in a client-server connection as an asynchronous operation. The authentication process uses the specified server credentials, authentication options, and extended protection policy.</summary>
  /// <param name="credential">The `System.Net.NetworkCredential` that is used to establish the identity of the client.</param>
  /// <param name="policy">The `System.Security.Authentication.ExtendedProtection.ExtendedProtectionPolicy` that is used for extended protection.</param>
  /// <param name="requiredProtectionLevel">One of the `System.Net.Security.ProtectionLevel` values, indicating the security services for the stream.</param>
  /// <param name="requiredImpersonationLevel">One of the `System.Security.Principal.TokenImpersonationLevel` values, indicating how the server can use the client's credentials to access resources.</param>
  /// <exception cref="T:System.ArgumentException">The `System.Security.Authentication.ExtendedProtection.ExtendedProtectionPolicy.CustomChannelBinding` and `System.Security.Authentication.ExtendedProtection.ExtendedProtectionPolicy.CustomServiceNames` on the extended protection policy passed in the `policy` parameter are both `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`credential` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`requiredImpersonationLevel` must be `System.Security.Principal.TokenImpersonationLevel.Identification`, `System.Security.Principal.TokenImpersonationLevel.Impersonation`, or `System.Security.Principal.TokenImpersonationLevel.Delegation`,</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed. You can use this object to try to r-authenticate.</exception>
  /// <exception cref="T:System.Security.Authentication.InvalidCredentialException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- This stream was used previously to attempt authentication as the client. You cannot use the stream to retry authentication as the server.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The `policy` parameter was set to `System.Security.Authentication.ExtendedProtection.PolicyEnforcement.Always` on a platform that does not support extended protection.</exception>
  /// <exception cref="T:System.NotSupportedException">Windows 95 and Windows 98 are not supported.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task AuthenticateAsServerAsync(NetworkCredential credential, ExtendedProtectionPolicy policy, ProtectionLevel requiredProtectionLevel, TokenImpersonationLevel requiredImpersonationLevel);

  /// <summary>Called by servers to authenticate the client, and optionally the server, in a client-server connection as an asynchronous operation. The authentication process uses the specified extended protection policy.</summary>
  /// <param name="policy">The `System.Security.Authentication.ExtendedProtection.ExtendedProtectionPolicy` that is used for extended protection.</param>
  /// <exception cref="T:System.ArgumentException">The `System.Security.Authentication.ExtendedProtection.ExtendedProtectionPolicy.CustomChannelBinding` and `System.Security.Authentication.ExtendedProtection.ExtendedProtectionPolicy.CustomServiceNames` on the extended protection policy passed in the `policy` parameter are both `null`.</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.Security.Authentication.InvalidCredentialException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The `policy` parameter was set to `System.Security.Authentication.ExtendedProtection.PolicyEnforcement.Always` on a platform that does not support extended protection.</exception>
  /// <exception cref="T:System.NotSupportedException">Windows 95 and Windows 98 are not supported.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task AuthenticateAsServerAsync(ExtendedProtectionPolicy policy);

  /// <summary>Called by clients to begin an asynchronous operation to authenticate the client, and optionally the server, in a client-server connection. This method does not block.</summary>
  /// <param name="asyncCallback">An `System.AsyncCallback` delegate that references the method to invoke when the authentication is complete.</param>
  /// <param name="asyncState">A user-defined object containing information about the operation. This object is passed to the `asyncCallback` delegate when the operation completes.</param>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.Security.Authentication.InvalidCredentialException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- This stream was used previously to attempt authentication as the server. You cannot use the stream to retry authentication as the client.</exception>
  /// <returns>An `System.IAsyncResult` object indicating the status of the asynchronous operation.</returns>
  public IAsyncResult BeginAuthenticateAsClient(AsyncCallback asyncCallback, object asyncState);

  /// <summary>Called by clients to begin an asynchronous operation to authenticate the client, and optionally the server, in a client-server connection. The authentication process uses the specified credentials and channel binding. This method does not block.</summary>
  /// <param name="credential">The `System.Net.NetworkCredential` that is used to establish the identity of the client.</param>
  /// <param name="binding">The `System.Security.Authentication.ExtendedProtection.ChannelBinding` that is used for extended protection.</param>
  /// <param name="targetName">The Service Principal Name (SPN) that uniquely identifies the server to authenticate.</param>
  /// <param name="asyncCallback">An `System.AsyncCallback` delegate that references the method to invoke when the authentication is complete.</param>
  /// <param name="asyncState">A user-defined object containing information about the write operation. This object is passed to the `asyncCallback` delegate when the operation completes.</param>
  /// <exception cref="T:System.ArgumentNullException">`credential` is `null`. -or- `targetName` is `null`.</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.Security.Authentication.InvalidCredentialException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- This stream was used previously to attempt authentication as the server. You cannot use the stream to retry authentication as the client.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <returns>An `System.IAsyncResult` object indicating the status of the asynchronous operation.</returns>
  public IAsyncResult BeginAuthenticateAsClient(NetworkCredential credential, ChannelBinding binding, string targetName, AsyncCallback asyncCallback, object asyncState);

  /// <summary>Called by clients to begin an asynchronous operation to authenticate the client, and optionally the server, in a client-server connection. The authentication process uses the specified credentials, authentication options, and channel binding. This method does not block.</summary>
  /// <param name="credential">The `System.Net.NetworkCredential` that is used to establish the identity of the client.</param>
  /// <param name="binding">The `System.Security.Authentication.ExtendedProtection.ChannelBinding` that is used for extended protection.</param>
  /// <param name="targetName">The Service Principal Name (SPN) that uniquely identifies the server to authenticate.</param>
  /// <param name="requiredProtectionLevel">One of the `System.Net.Security.ProtectionLevel` values, indicating the security services for the stream.</param>
  /// <param name="allowedImpersonationLevel">One of the `System.Security.Principal.TokenImpersonationLevel` values, indicating how the server can use the client's credentials to access resources.</param>
  /// <param name="asyncCallback">An `System.AsyncCallback` delegate that references the method to invoke when the authentication is complete.</param>
  /// <param name="asyncState">A user-defined object containing information about the write operation. This object is passed to the `asyncCallback` delegate when the operation completes.</param>
  /// <exception cref="T:System.ArgumentNullException">`credential` is `null`. -or- `targetName` is `null`.</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.Security.Authentication.InvalidCredentialException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- This stream was used previously to attempt authentication as the server. You cannot use the stream to retry authentication as the client.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <returns>An `System.IAsyncResult` object indicating the status of the asynchronous operation.</returns>
  public IAsyncResult BeginAuthenticateAsClient(NetworkCredential credential, ChannelBinding binding, string targetName, ProtectionLevel requiredProtectionLevel, TokenImpersonationLevel allowedImpersonationLevel, AsyncCallback asyncCallback, object asyncState);

  /// <summary>Called by clients to begin an asynchronous operation to authenticate the client, and optionally the server, in a client-server connection. The authentication process uses the specified credentials. This method does not block.</summary>
  /// <param name="credential">The `System.Net.NetworkCredential` that is used to establish the identity of the client.</param>
  /// <param name="targetName">The Service Principal Name (SPN) that uniquely identifies the server to authenticate.</param>
  /// <param name="asyncCallback">An `System.AsyncCallback` delegate that references the method to invoke when the authentication is complete.</param>
  /// <param name="asyncState">A user-defined object containing information about the write operation. This object is passed to the `asyncCallback` delegate when the operation completes.</param>
  /// <exception cref="T:System.ArgumentNullException">`credential` is `null`. -or- `targetName` is `null`.</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.Security.Authentication.InvalidCredentialException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- This stream was used previously to attempt authentication as the server. You cannot use the stream to retry authentication as the client.</exception>
  /// <returns>An `System.IAsyncResult` object indicating the status of the asynchronous operation.</returns>
  public IAsyncResult BeginAuthenticateAsClient(NetworkCredential credential, string targetName, AsyncCallback asyncCallback, object asyncState);

  /// <summary>Called by clients to begin an asynchronous operation to authenticate the client, and optionally the server, in a client-server connection. The authentication process uses the specified credentials and authentication options. This method does not block.</summary>
  /// <param name="credential">The `System.Net.NetworkCredential` that is used to establish the identity of the client.</param>
  /// <param name="targetName">The Service Principal Name (SPN) that uniquely identifies the server to authenticate.</param>
  /// <param name="requiredProtectionLevel">One of the `System.Net.Security.ProtectionLevel` values, indicating the security services for the stream.</param>
  /// <param name="allowedImpersonationLevel">One of the `System.Security.Principal.TokenImpersonationLevel` values, indicating how the server can use the client's credentials to access resources.</param>
  /// <param name="asyncCallback">An `System.AsyncCallback` delegate that references the method to invoke when the authentication is complete.</param>
  /// <param name="asyncState">A user-defined object containing information about the write operation. This object is passed to the `asyncCallback` delegate when the operation completes.</param>
  /// <exception cref="T:System.ArgumentNullException">`credential` is `null`. -or- `targetName` is `null`.</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.Security.Authentication.InvalidCredentialException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- This stream was used previously to attempt authentication as the server. You cannot use the stream to retry authentication as the client.</exception>
  /// <returns>An `System.IAsyncResult` object indicating the status of the asynchronous operation.</returns>
  public IAsyncResult BeginAuthenticateAsClient(NetworkCredential credential, string targetName, ProtectionLevel requiredProtectionLevel, TokenImpersonationLevel allowedImpersonationLevel, AsyncCallback asyncCallback, object asyncState);

  /// <summary>Called by servers to begin an asynchronous operation to authenticate the client, and optionally the server, in a client-server connection. This method does not block.</summary>
  /// <param name="asyncCallback">An `System.AsyncCallback` delegate that references the method to invoke when the authentication is complete.</param>
  /// <param name="asyncState">A user-defined object containing information about the operation. This object is passed to the `asyncCallback` delegate when the operation completes.</param>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.Security.Authentication.InvalidCredentialException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.NotSupportedException">Windows 95 and Windows 98 are not supported.</exception>
  /// <returns>An `System.IAsyncResult` object indicating the status of the asynchronous operation.</returns>
  public IAsyncResult BeginAuthenticateAsServer(AsyncCallback asyncCallback, object asyncState);

  /// <summary>Called by servers to begin an asynchronous operation to authenticate the client, and optionally the server, in a client-server connection. The authentication process uses the specified server credentials and authentication options. This method does not block.</summary>
  /// <param name="credential">The `System.Net.NetworkCredential` that is used to establish the identity of the client.</param>
  /// <param name="requiredProtectionLevel">One of the `System.Net.Security.ProtectionLevel` values, indicating the security services for the stream.</param>
  /// <param name="requiredImpersonationLevel">One of the `System.Security.Principal.TokenImpersonationLevel` values, indicating how the server can use the client's credentials to access resources.</param>
  /// <param name="asyncCallback">An `System.AsyncCallback` delegate that references the method to invoke when the authentication is complete.</param>
  /// <param name="asyncState">A user-defined object containing information about the operation. This object is passed to the `asyncCallback` delegate when the operation completes.</param>
  /// <exception cref="T:System.ArgumentNullException">`credential` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`requiredImpersonationLevel` must be `System.Security.Principal.TokenImpersonationLevel.Identification`, `System.Security.Principal.TokenImpersonationLevel.Impersonation`, or `System.Security.Principal.TokenImpersonationLevel.Delegation`,</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.Security.Authentication.InvalidCredentialException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- This stream was used previously to attempt authentication as the client. You cannot use the stream to retry authentication as the server.</exception>
  /// <exception cref="T:System.NotSupportedException">Windows 95 and Windows 98 are not supported.</exception>
  /// <returns>An `System.IAsyncResult` object indicating the status of the asynchronous operation.</returns>
  public IAsyncResult BeginAuthenticateAsServer(NetworkCredential credential, ProtectionLevel requiredProtectionLevel, TokenImpersonationLevel requiredImpersonationLevel, AsyncCallback asyncCallback, object asyncState);

  /// <summary>Called by servers to begin an asynchronous operation to authenticate the client, and optionally the server, in a client-server connection. The authentication process uses the specified server credentials, authentication options, and extended protection policy. This method does not block.</summary>
  /// <param name="credential">The `System.Net.NetworkCredential` that is used to establish the identity of the client.</param>
  /// <param name="policy">The `System.Security.Authentication.ExtendedProtection.ExtendedProtectionPolicy` that is used for extended protection.</param>
  /// <param name="requiredProtectionLevel">One of the `System.Net.Security.ProtectionLevel` values, indicating the security services for the stream.</param>
  /// <param name="requiredImpersonationLevel">One of the `System.Security.Principal.TokenImpersonationLevel` values, indicating how the server can use the client's credentials to access resources.</param>
  /// <param name="asyncCallback">An `System.AsyncCallback` delegate that references the method to invoke when the authentication is complete.</param>
  /// <param name="asyncState">A user-defined object containing information about the write operation. This object is passed to the `asyncCallback` delegate when the operation completes.</param>
  /// <exception cref="T:System.ArgumentException">The `System.Security.Authentication.ExtendedProtection.ExtendedProtectionPolicy.CustomChannelBinding` and `System.Security.Authentication.ExtendedProtection.ExtendedProtectionPolicy.CustomServiceNames` on the extended protection policy passed in the `policy` parameter are both `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`credential` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`requiredImpersonationLevel` must be `System.Security.Principal.TokenImpersonationLevel.Identification`, `System.Security.Principal.TokenImpersonationLevel.Impersonation`, or `System.Security.Principal.TokenImpersonationLevel.Delegation`,</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.Security.Authentication.InvalidCredentialException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has already occurred. -or- This stream was used previously to attempt authentication as the client. You cannot use the stream to retry authentication as the server.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The `policy` parameter was set to `System.Security.Authentication.ExtendedProtection.PolicyEnforcement.Always` on a platform that does not support extended protection.</exception>
  /// <exception cref="T:System.NotSupportedException">Windows 95 and Windows 98 are not supported.</exception>
  /// <returns>An `System.IAsyncResult` object indicating the status of the asynchronous operation.</returns>
  public IAsyncResult BeginAuthenticateAsServer(NetworkCredential credential, ExtendedProtectionPolicy policy, ProtectionLevel requiredProtectionLevel, TokenImpersonationLevel requiredImpersonationLevel, AsyncCallback asyncCallback, object asyncState);

  /// <summary>Called by servers to begin an asynchronous operation to authenticate the client, and optionally the server, in a client-server connection. The authentication process uses the specified extended protection policy. This method does not block.</summary>
  /// <param name="policy">The `System.Security.Authentication.ExtendedProtection.ExtendedProtectionPolicy` that is used for extended protection.</param>
  /// <param name="asyncCallback">An `System.AsyncCallback` delegate that references the method to invoke when the authentication is complete.</param>
  /// <param name="asyncState">A user-defined object containing information about the write operation. This object is passed to the `asyncCallback` delegate when the operation completes.</param>
  /// <exception cref="T:System.ArgumentException">The `System.Security.Authentication.ExtendedProtection.ExtendedProtectionPolicy.CustomChannelBinding` and `System.Security.Authentication.ExtendedProtection.ExtendedProtectionPolicy.CustomServiceNames` on the extended protection policy passed in the `policy` parameter are both `null`.</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.Security.Authentication.InvalidCredentialException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The `policy` parameter was set to `System.Security.Authentication.ExtendedProtection.PolicyEnforcement.Always` on a platform that does not support extended protection.</exception>
  /// <exception cref="T:System.NotSupportedException">Windows 95 and Windows 98 are not supported.</exception>
  /// <returns>An `System.IAsyncResult` object indicating the status of the asynchronous operation.</returns>
  public IAsyncResult BeginAuthenticateAsServer(ExtendedProtectionPolicy policy, AsyncCallback asyncCallback, object asyncState);

  /// <summary>Begins an asynchronous read operation that reads data from the stream and stores it in the specified array.</summary>
  /// <param name="buffer">A `System.Byte` array that receives the bytes read from the stream.</param>
  /// <param name="offset">The zero-based location in `buffer` at which to begin storing the data read from this stream.</param>
  /// <param name="count">The maximum number of bytes to read from the stream.</param>
  /// <param name="asyncCallback">An `System.AsyncCallback` delegate that references the method to invoke when the read operation is complete.</param>
  /// <param name="asyncState">A user-defined object containing information about the read operation. This object is passed to the `asyncCallback` delegate when the operation completes.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`offset` is less than 0. -or- `offset` is greater than the length of `buffer`. -or- `offset` plus `count` is greater than the length of `buffer`.</exception>
  /// <exception cref="T:System.IO.IOException">The read operation failed. -or- Encryption is in use, but the data could not be decrypted.</exception>
  /// <exception cref="T:System.NotSupportedException">There is already a read operation in progress.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has not occurred.</exception>
  /// <returns>An `System.IAsyncResult` object indicating the status of the asynchronous operation.</returns>
  public IAsyncResult BeginRead(byte[] buffer, int offset, int count, AsyncCallback asyncCallback, object asyncState);

  /// <summary>Begins an asynchronous write operation that writes `System.Byte`s from the specified buffer to the stream.</summary>
  /// <param name="buffer">A `System.Byte` array that supplies the bytes to be written to the stream.</param>
  /// <param name="offset">The zero-based location in `buffer` at which to begin reading bytes to be written to the stream.</param>
  /// <param name="count">An `System.Int32` value that specifies the number of bytes to read from `buffer`.</param>
  /// <param name="asyncCallback">An `System.AsyncCallback` delegate that references the method to invoke when the write operation is complete.</param>
  /// <param name="asyncState">A user-defined object containing information about the write operation. This object is passed to the `asyncCallback` delegate when the operation completes.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`offset` is less than 0. -or- `offset` is greater than the length of `buffer`. -or- `offset` plus count is greater than the length of `buffer`.</exception>
  /// <exception cref="T:System.IO.IOException">The write operation failed. -or- Encryption is in use, but the data could not be encrypted.</exception>
  /// <exception cref="T:System.NotSupportedException">There is already a write operation in progress.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has not occurred.</exception>
  /// <returns>An `System.IAsyncResult` object indicating the status of the asynchronous operation.</returns>
  public IAsyncResult BeginWrite(byte[] buffer, int offset, int count, AsyncCallback asyncCallback, object asyncState);

  /// <summary>Asynchronously releases the unmanaged and managed resources used by the `System.Net.Security.NegotiateStream`.</summary>
  /// <returns>A task that represents the asynchronous dispose operation.</returns>
  public ValueTask DisposeAsync();

  /// <summary>Ends a pending asynchronous client authentication operation that was started with a call to `erload:System.Net.Security.NegotiateStream.BeginAuthenticateAsClient`.</summary>
  /// <param name="asyncResult">An `System.IAsyncResult` instance returned by a call to `erload:System.Net.Security.NegotiateStream.BeginAuthenticateAsClient`.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`asyncResult` was not created by a call to `erload:System.Net.Security.NegotiateStream.BeginAuthenticateAsClient`.</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.Security.Authentication.InvalidCredentialException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.InvalidOperationException">There is no pending client authentication to complete.</exception>
  public void EndAuthenticateAsClient(IAsyncResult asyncResult);

  /// <summary>Ends a pending asynchronous client authentication operation that was started with a call to `erload:System.Net.Security.NegotiateStream.BeginAuthenticateAsServer`.</summary>
  /// <param name="asyncResult">An `System.IAsyncResult` instance returned by a call to `erload:System.Net.Security.NegotiateStream.BeginAuthenticateAsServer`.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`asyncResult` was not created by a call to `erload:System.Net.Security.NegotiateStream.BeginAuthenticateAsServer`.</exception>
  /// <exception cref="T:System.Security.Authentication.AuthenticationException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.Security.Authentication.InvalidCredentialException">The authentication failed. You can use this object to retry the authentication.</exception>
  /// <exception cref="T:System.InvalidOperationException">There is no pending authentication to complete.</exception>
  public void EndAuthenticateAsServer(IAsyncResult asyncResult);

  /// <summary>Ends an asynchronous read operation that was started with a call to `System.Net.Security.NegotiateStream.BeginRead(System.Byte[],System.Int32,System.Int32,System.AsyncCallback,System.Object)`.</summary>
  /// <param name="asyncResult">An `System.IAsyncResult` instance returned by a call to `System.Net.Security.NegotiateStream.BeginRead(System.Byte[],System.Int32,System.Int32,System.AsyncCallback,System.Object)`.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The asyncResult was not created by a call to `System.Net.Security.NegotiateStream.BeginRead(System.Byte[],System.Int32,System.Int32,System.AsyncCallback,System.Object)`.</exception>
  /// <exception cref="T:System.InvalidOperationException">There is no pending read operation to complete. -or- Authentication has not occurred.</exception>
  /// <exception cref="T:System.IO.IOException">The read operation failed.</exception>
  /// <returns>A `System.Int32` value that specifies the number of bytes read from the underlying stream.</returns>
  public int EndRead(IAsyncResult asyncResult);

  /// <summary>Ends an asynchronous write operation that was started with a call to `System.Net.Security.NegotiateStream.BeginWrite(System.Byte[],System.Int32,System.Int32,System.AsyncCallback,System.Object)`.</summary>
  /// <param name="asyncResult">An `System.IAsyncResult` instance returned by a call to `System.Net.Security.NegotiateStream.BeginWrite(System.Byte[],System.Int32,System.Int32,System.AsyncCallback,System.Object)`.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The asyncResult was not created by a call to `System.Net.Security.NegotiateStream.BeginWrite(System.Byte[],System.Int32,System.Int32,System.AsyncCallback,System.Object)`.</exception>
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

  /// <summary>Reads data from this stream and stores it in the specified array.</summary>
  /// <param name="buffer">A `System.Byte` array that receives the bytes read from the stream.</param>
  /// <param name="offset">A `System.Int32` containing the zero-based location in `buffer` at which to begin storing the data read from this stream.</param>
  /// <param name="count">A `System.Int32` containing the maximum number of bytes to read from the stream.</param>
  /// <exception cref="T:System.IO.IOException">The read operation failed.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has not occurred.</exception>
  /// <exception cref="T:System.NotSupportedException">A `System.Net.Security.NegotiateStream.Read(System.Byte[],System.Int32,System.Int32)` operation is already in progress.</exception>
  /// <returns>An `System.Int32` value that specifies the number of bytes read from the underlying stream. When there is no more data to be read, returns 0.</returns>
  public int Read(byte[] buffer, int offset, int count);

  /// <summary>Reads data asynchronously from this stream and stores it in the specified array.</summary>
  /// <param name="buffer">A `System.Byte` array that receives the bytes read from the stream.</param>
  /// <param name="offset">A `System.Int32` containing the zero-based location in `buffer` at which to begin storing the data read from this stream.</param>
  /// <param name="count">A `System.Int32` containing the maximum number of bytes to read from the stream.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.IO.IOException">The read operation failed.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has not occurred.</exception>
  /// <exception cref="T:System.NotSupportedException">A `System.Net.Security.NegotiateStream.Read(System.Byte[],System.Int32,System.Int32)` operation is already in progress.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>An `System.Int32` value that specifies the number of bytes read from the underlying stream. When there is no more data to be read, returns 0.</returns>
  public Task<int> ReadAsync(byte[] buffer, int offset, int count, CancellationToken cancellationToken);

  /// <summary>Reads data asynchronously from the `System.Net.Security.NegotiateStream` and stores it in a byte memory range as an asynchronous operation.</summary>
  /// <param name="buffer">The buffer to write the data to.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.IO.IOException">The read operation failed.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has not occurred.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A `System.Threading.Tasks.ValueTask` that represents the asynchronous read operation. The value of its `System.Threading.Tasks.ValueTask.Result` property contains the total number of bytes read into `buffer`.</returns>
  public ValueTask<int> ReadAsync(Memory<byte> buffer, CancellationToken cancellationToken = default);

  /// <summary>Throws `System.NotSupportedException`.</summary>
  /// <param name="offset">This value is ignored.</param>
  /// <param name="origin">This value is ignored.</param>
  /// <exception cref="T:System.NotSupportedException">Seeking is not supported on `System.Net.Security.NegotiateStream`.</exception>
  /// <returns>Always throws a `System.NotSupportedException`.</returns>
  public long Seek(long offset, SeekOrigin origin);

  /// <summary>Sets the length of the underlying stream.</summary>
  /// <param name="value">An `System.Int64` value that specifies the length of the stream.</param>
  public void SetLength(long value);

  /// <summary>Write the specified number of `System.Byte`s to the underlying stream using the specified buffer and offset.</summary>
  /// <param name="buffer">A `System.Byte` array that supplies the bytes written to the stream.</param>
  /// <param name="offset">An `System.Int32` containing the zero-based location in `buffer` at which to begin reading bytes to be written to the stream.</param>
  /// <param name="count">A `System.Int32` containing the number of bytes to read from `buffer`.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`offset` is less than 0. -or- `offset` is greater than the length of `buffer`. -or- `offset` plus count is greater than the length of `buffer`.</exception>
  /// <exception cref="T:System.IO.IOException">The write operation failed. -or- Encryption is in use, but the data could not be encrypted.</exception>
  /// <exception cref="T:System.NotSupportedException">There is already a write operation in progress.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has not occurred.</exception>
  public void Write(byte[] buffer, int offset, int count);

  /// <summary>Write asynchronously the specified number of `System.Byte`s to the underlying stream.</summary>
  /// <param name="buffer">A `System.Byte` array that supplies the bytes written to the stream.</param>
  /// <param name="offset">An `System.Int32` containing the zero-based location in `buffer` at which to begin reading bytes to be written to the stream.</param>
  /// <param name="count">A `System.Int32` containing the number of bytes to read from `buffer`.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`offset` is less than 0. -or- `offset` is greater than the length of `buffer`. -or- `offset` plus count is greater than the length of `buffer`.</exception>
  /// <exception cref="T:System.IO.IOException">The write operation failed. -or- Encryption is in use, but the data could not be encrypted.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has not occurred.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A `System.Threading.Tasks.Task` that represents the asynchronous read operation.</returns>
  public Task WriteAsync(byte[] buffer, int offset, int count, CancellationToken cancellationToken);

  /// <summary>Write asynchronously the specified number of `System.Byte`s to the underlying stream.</summary>
  /// <param name="buffer">A region of memory that contains the data to write to the `System.Net.Security.NegotiateStream`.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <exception cref="T:System.InvalidOperationException">Authentication has not occurred.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A `System.Threading.Tasks.ValueTask` that represents the asynchronous read operation.</returns>
  public ValueTask WriteAsync(ReadOnlyMemory<byte> buffer, CancellationToken cancellationToken = default);
}
