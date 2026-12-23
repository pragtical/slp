using System.Net.Quic;

/// <summary>Represents a listener that listens for incoming QUIC connections. `System.Net.Quic.QuicListener` can accept multiple `System.Net.Quic.QuicConnection`.</summary>
public class QuicListener {

  /// <summary>Gets a value that indicates whether QUIC is supported for server scenarios on the current machine.</summary>
  /// <returns>`true` if QUIC is supported on the current machine and can be used; otherwise, `false`.</returns>
  public static bool IsSupported { get; }

  /// <summary>Gets the actual listening endpoint.</summary>
  public IPEndPoint LocalEndPoint { get; }

  /// <summary>Accepts an inbound `System.Net.Quic.QuicConnection`.</summary>
  /// <param name="cancellationToken">A cancellation token that can be used to cancel the asynchronous operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that contains a fully connected `System.Net.Quic.QuicConnection` that successfully finished the handshake and is ready to be used.</returns>
  public ValueTask<QuicConnection> AcceptConnectionAsync(CancellationToken cancellationToken = default);

  /// <summary>Stops listening for new connections and releases all resources associated with the listener.</summary>
  /// <returns>A task that represents the asynchronous dispose operation.</returns>
  public ValueTask DisposeAsync();

  /// <summary>Creates a new `System.Net.Quic.QuicListener` and starts listening for new connections.</summary>
  /// <param name="options">Options for the listener.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to cancel the asynchronous operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>An asynchronous task that completes with the started listener.</returns>
  public static ValueTask<QuicListener> ListenAsync(QuicListenerOptions options, CancellationToken cancellationToken = default);

  /// <summary>Returns a string that represents the current object.</summary>
  /// <returns>A string that represents the current object.</returns>
  public string ToString();
}
