using System.Net.Quic;

/// <summary>Shared options for both client (outbound) and server (inbound) `System.Net.Quic.QuicConnection`.</summary>
public class QuicConnectionOptions {

  /// <summary>Gets or sets the error code used for `System.Net.Quic.QuicConnection.CloseAsync(System.Int64,System.Threading.CancellationToken)` when the connection is disposed.</summary>
  public long DefaultCloseErrorCode { get; set; }

  /// <summary>Gets or sets the error code used when the stream needs to abort the read or write side of the stream internally.</summary>
  public long DefaultStreamErrorCode { get; set; }

  /// <summary>Gets or sets the upper bound on time when the handshake must complete. If the handshake does not complete in this time, the connection is aborted.</summary>
  /// <returns>The upper bound on time when the handshake must complete. The default is 10 seconds.</returns>
  public TimeSpan HandshakeTimeout { get; set; }

  /// <summary>Gets or sets the idle timeout for connections. The idle timeout is the time after which the connection will be closed. Default `System.TimeSpan.Zero` means underlying implementation default idle timeout.</summary>
  /// <returns>The idle timeout for connections. The default is `System.TimeSpan.Zero`, which means that the default idle timeout of the underlying implementation is used.</returns>
  public TimeSpan IdleTimeout { get; set; }

  /// <summary>Gets or sets the initial receive window sizes for the connection and individual stream types.</summary>
  public QuicReceiveWindowSizes InitialReceiveWindowSizes { get; set; }

  /// <summary>Gets or sets the interval at which PING frames are sent on the connection.</summary>
  /// <returns>The interval at which PING frames are sent on the connection. The default value is `System.Threading.Timeout.InfiniteTimeSpan`, which means PING frames are never sent.</returns>
  public TimeSpan KeepAliveInterval { get; set; }

  /// <summary>Gets or sets the maximum number of concurrent bidirectional streams that the remote peer connection can create on an open connection.</summary>
  /// <returns>The limit on the number of bidirectional streams the remote peer connection can create on an open connection. The default is 0 for client connections and 100 for server connections.</returns>
  public int MaxInboundBidirectionalStreams { get; set; }

  /// <summary>Gets or sets the maximum number of concurrent unidirectional streams that the remote peer connection can create on an open connection.</summary>
  /// <returns>The limit on the number of unidirectional streams the remote peer connection can create on an open connection. The default is 0 for client connections and 10 for server connections.</returns>
  public int MaxInboundUnidirectionalStreams { get; set; }

  /// <summary>Optional callback that is invoked when new stream limit is released by the peer. Corresponds to receiving a MAX_STREAMS frame.</summary>
  public Action<QuicConnection,QuicStreamCapacityChangedArgs> StreamCapacityCallback { get; set; }
}
