using System.Net.Security;

/// <summary>Represents a stateful authentication exchange that uses the Negotiate, NTLM, or Kerberos security protocols to authenticate the client or server, in client-server communication.</summary>
public class NegotiateAuthentication {

  /// <summary>Gets a value that indicates the negotiated level of impersonation.</summary>
  public TokenImpersonationLevel ImpersonationLevel { get; }

  /// <summary>Gets a value that indicates whether authentication was successfully completed and the session was established.</summary>
  public bool IsAuthenticated { get; }

  /// <summary>Gets a value that indicates whether data encryption was negotiated.</summary>
  public bool IsEncrypted { get; }

  /// <summary>Gets a value that indicates whether both server and client have been authenticated.</summary>
  public bool IsMutuallyAuthenticated { get; }

  /// <summary>Gets a value that indicates whether the local side of the authentication is representing the server.</summary>
  public bool IsServer { get; }

  /// <summary>Gets a value that indicates whether data signing was negotiated.</summary>
  public bool IsSigned { get; }

  /// <summary>Gets the name of the negotiated authentication package.</summary>
  public string Package { get; }

  /// <summary>Indicates the negotiated level of protection.</summary>
  public ProtectionLevel ProtectionLevel { get; }

  /// <summary>Gets information about the identity of the remote party.</summary>
  /// <exception cref="T:System.InvalidOperationException">Authentication failed or has not occurred.</exception>
  /// <exception cref="T:System.ComponentModel.Win32Exception">System error occurred when trying to retrieve the identity.</exception>
  /// <returns>An `System.Security.Principal.IIdentity` object that describes the identity of the remote endpoint.</returns>
  public IIdentity RemoteIdentity { get; }

  /// <summary>Gets the target name (service principal name) of the server.</summary>
  public string TargetName { get; }

  /// <summary>Initializes a new instance of the `System.Net.Security.NegotiateAuthentication` for client-side authentication session.</summary>
  /// <param name="clientOptions">The property bag for the authentication options.</param>
  public NegotiateAuthentication(NegotiateAuthenticationClientOptions clientOptions);

  /// <summary>Initializes a new instance of the `System.Net.Security.NegotiateAuthentication` for server-side authentication session.</summary>
  /// <param name="serverOptions">The property bag for the authentication options.</param>
  public NegotiateAuthentication(NegotiateAuthenticationServerOptions serverOptions);

  /// <summary>Computes the integrity check of a given message.</summary>
  /// <param name="message">Input message for MIC calculation.</param>
  /// <param name="signatureWriter">Buffer writer where the MIC is written.</param>
  /// <exception cref="T:System.InvalidOperationException">Authentication failed or has not occurred.</exception>
  public void ComputeIntegrityCheck(ReadOnlySpan<byte> message, IBufferWriter<byte> signatureWriter);

  /// <summary>Releases the unmanaged resources used by the `System.Net.Security.NegotiateAuthentication` and optionally releases the managed resources.</summary>
  public void Dispose();

  /// <summary>Evaluates an authentication token sent by the other party and returns a token in response.</summary>
  /// <param name="incomingBlob">Incoming authentication token, or empty value when initiating the authentication exchange.</param>
  /// <param name="statusCode">Status code returned by the authentication provider.</param>
  /// <returns>An outgoing authentication token to be sent to the other party.</returns>
  public byte[] GetOutgoingBlob(ReadOnlySpan<byte> incomingBlob, out NegotiateAuthenticationStatusCode statusCode);

  /// <summary>Evaluates an authentication token sent by the other party and returns a token in response.</summary>
  /// <param name="incomingBlob">Incoming authentication token, or empty value when initiating the authentication exchange. Encoded as base64.</param>
  /// <param name="statusCode">Status code returned by the authentication provider.</param>
  /// <returns>An outgoing authentication token to be sent to the other party, encoded as base64.</returns>
  public string GetOutgoingBlob(string incomingBlob, out NegotiateAuthenticationStatusCode statusCode);

  /// <summary>Unwraps an input message with signature or encryption applied by the other party.</summary>
  /// <param name="input">Input message to be unwrapped.</param>
  /// <param name="outputWriter">Buffer writter where the unwrapped message is written.</param>
  /// <param name="wasEncrypted">When this method returns, contains a value that indicates whether the wrapped message had encryption applied.</param>
  /// <exception cref="T:System.InvalidOperationException">Authentication failed or has not occurred.</exception>
  /// <returns>```System.Net.Security.NegotiateAuthenticationStatusCode.Completed` on success.```System.Net.Security.NegotiateAuthenticationStatusCode.MessageAltered` if the message signature was invalid.```System.Net.Security.NegotiateAuthenticationStatusCode.InvalidToken` if the wrapped message was in invalid format.``Other `System.Net.Security.NegotiateAuthenticationStatusCode` values on failure.``</returns>
  public NegotiateAuthenticationStatusCode Unwrap(ReadOnlySpan<byte> input, IBufferWriter<byte> outputWriter, out bool wasEncrypted);

  /// <summary>Unwraps, in place, an input message with signature or encryption applied by the other party.</summary>
  /// <param name="input">The input message to be unwrapped. When this method returns, contains the decoded data.</param>
  /// <param name="unwrappedOffset">When this method returns, contains the offset in the input buffer where the unwrapped message was written.</param>
  /// <param name="unwrappedLength">When this method returns, contains the length of the unwrapped message.</param>
  /// <param name="wasEncrypted">When this method returns, contains a value that specifies whether the wrapped message had encryption applied.</param>
  /// <exception cref="T:System.InvalidOperationException">Authentication failed or has not occurred.</exception>
  /// <returns>```System.Net.Security.NegotiateAuthenticationStatusCode.Completed` on success.```System.Net.Security.NegotiateAuthenticationStatusCode.MessageAltered` if the message signature was invalid.```System.Net.Security.NegotiateAuthenticationStatusCode.InvalidToken` if the wrapped message was in invalid format.``Other `System.Net.Security.NegotiateAuthenticationStatusCode` values on failure.``</returns>
  public NegotiateAuthenticationStatusCode UnwrapInPlace(Span<byte> input, out int unwrappedOffset, out int unwrappedLength, out bool wasEncrypted);

  /// <summary>Verifies the message integrity check of a given message.</summary>
  /// <param name="message">Input message for MIC calculation.</param>
  /// <param name="signature">MIC to be verified.</param>
  /// <exception cref="T:System.InvalidOperationException">Authentication failed or has not occurred.</exception>
  /// <returns>`true` if the MIC is successfully verified, otherwise `false`.</returns>
  public bool VerifyIntegrityCheck(ReadOnlySpan<byte> message, ReadOnlySpan<byte> signature);

  /// <summary>Wraps an input message with a signature and optionally an encryption.</summary>
  /// <param name="input">Input message to be wrapped.</param>
  /// <param name="outputWriter">Buffer writter where the wrapped message is written.</param>
  /// <param name="requestEncryption">`true` to request encryption; otherwise, `false`.</param>
  /// <param name="isEncrypted">When this method returns, contains a value that indicates whether encryption was applied in the wrapping.</param>
  /// <exception cref="T:System.InvalidOperationException">Authentication failed or has not occurred.</exception>
  /// <returns>`System.Net.Security.NegotiateAuthenticationStatusCode.Completed` on success, or other `System.Net.Security.NegotiateAuthenticationStatusCode` values on failure.</returns>
  public NegotiateAuthenticationStatusCode Wrap(ReadOnlySpan<byte> input, IBufferWriter<byte> outputWriter, bool requestEncryption, out bool isEncrypted);
}
