using System.Net.Quic;

/// <summary>Represents a QUIC connection, which doesn't send or receive data itself but rather allows opening or accepting multiple `System.Net.Quic.QuicStream`.</summary>
public class QuicConnection {

  /// <summary>Gets a value that indicates whether QUIC is supported for client scenarios on the current machine.</summary>
  /// <returns>`true` if QUIC is supported on the current machine and can be used; otherwise, `false`.</returns>
  public static bool IsSupported { get; }

  /// <summary>Gets the local endpoint used for this connection.</summary>
  public IPEndPoint LocalEndPoint { get; }

  /// <summary>Gets the final, negotiated application protocol.</summary>
  public SslApplicationProtocol NegotiatedApplicationProtocol { get; }

  /// <summary>Gets the cipher suite that was negotiated for this connection.</summary>
  public TlsCipherSuite NegotiatedCipherSuite { get; }

  /// <summary>Gets a `System.Security.Authentication.SslProtocols` value that indicates the security protocol used to authenticate this connection.</summary>
  public SslProtocols SslProtocol { get; }

  /// <summary>Gets the certificate provided by the peer.</summary>
  public X509Certificate RemoteCertificate { get; }

  /// <summary>Gets the remote endpoint used for this connection.</summary>
  public IPEndPoint RemoteEndPoint { get; }

  /// <summary>Gets the name of the server the client is trying to connect to. That name is used for server certificate validation. It can be a DNS name or an IP address.</summary>
  /// <returns>The name of the server the client is trying to connect to.</returns>
  public string TargetHostName { get; }

  /// <summary>Accepts an inbound `System.Net.Quic.QuicStream`.</summary>
  /// <param name="cancellationToken">A cancellation token that can be used to cancel the asynchronous operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>An asynchronous task that completes with the accepted `System.Net.Quic.QuicStream`.</returns>
  public ValueTask<QuicStream> AcceptInboundStreamAsync(CancellationToken cancellationToken = default);

  /// <summary>Closes the connection with the application provided-code.</summary>
  /// <param name="errorCode">An application-provided code with the reason for closure.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to cancel the asynchronous operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>An asynchronous task that completes when the connection is closed.</returns>
  public ValueTask CloseAsync(long errorCode, CancellationToken cancellationToken = default);

  /// <summary>Creates a new `System.Net.Quic.QuicConnection` and connects it to the peer.</summary>
  /// <param name="options">Options for the connection.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to cancel the asynchronous operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>An asynchronous task that completes with the connected connection.</returns>
  public static ValueTask<QuicConnection> ConnectAsync(QuicClientConnectionOptions options, CancellationToken cancellationToken = default);

  /// <summary>If not closed explicitly by `System.Net.Quic.QuicConnection.CloseAsync(System.Int64,System.Threading.CancellationToken)`, closes the connection silently (leading to idle timeout on the peer side) and releases all resources associated with the connection.</summary>
  /// <returns>A task that represents the asynchronous dispose operation.</returns>
  public ValueTask DisposeAsync();

  /// <summary>Creates an outbound unidirectional or bidirectional `System.Net.Quic.QuicStream`.</summary>
  /// <param name="type">The type of the stream, either unidirectional or bidirectional.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to cancel the asynchronous operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>An asynchronous task that completes with the opened `System.Net.Quic.QuicStream`.</returns>
  public ValueTask<QuicStream> OpenOutboundStreamAsync(QuicStreamType type, CancellationToken cancellationToken = default);

  /// <summary>Returns a string that represents the current object.</summary>
  /// <returns>A string that represents the current object.</returns>
  public string ToString();
}
