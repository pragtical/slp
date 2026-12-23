using System.Net.ServerSentEvents;

/// <summary>Provides a parser for server-sent events information.</summary>
public class SseParser<T> {

  /// <summary>Gets the last event ID.</summary>
  public string LastEventId { get; }

  /// <summary>Gets the reconnection interval.</summary>
  public TimeSpan ReconnectionInterval { get; }

  /// <summary>Gets an enumerable of the server-sent events from this parser.</summary>
  /// <exception cref="T:System.InvalidOperationException">The parser has already been enumerated. Such an exception may propagate out of a call to `System.Collections.IEnumerator.MoveNext`.</exception>
  public IEnumerable<SseItem<T>> Enumerate();

  /// <summary>Gets an asynchronous enumerable of the server-sent events from this parser.</summary>
  /// <param name="cancellationToken">The cancellation token to use to cancel the enumeration.</param>
  /// <exception cref="T:System.InvalidOperationException">The parser has already been enumerated. Such an exception may propagate out of a call to `System.Collections.Generic.IAsyncEnumerator.MoveNextAsync`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The enumeration was canceled. Such an exception may propagate out of a call to `System.Collections.Generic.IAsyncEnumerator.MoveNextAsync`.</exception>
  public IAsyncEnumerable<SseItem<T>> EnumerateAsync(CancellationToken cancellationToken = default);
}
