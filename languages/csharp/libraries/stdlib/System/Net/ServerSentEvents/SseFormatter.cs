using System.Net.ServerSentEvents;

/// <summary>Provides methods for formatting server-sent events.</summary>
public class SseFormatter {

  /// <summary>Writes the `source` of server-sent events to the `destination` stream.</summary>
  /// <param name="source">The events to write to the stream.</param>
  /// <param name="destination">The destination stream to write the events.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that can be used to cancel the write operation.</param>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public static Task WriteAsync(IAsyncEnumerable<SseItem<string>> source, Stream destination, CancellationToken cancellationToken = default);

  /// <summary>Writes the `source` of server-sent events to the `destination` stream.</summary>
  /// <param name="source">The events to write to the stream.</param>
  /// <param name="destination">The destination stream to write the events.</param>
  /// <param name="itemFormatter">The formatter for the data field of given event.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that can be used to cancel the write operation.</param>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public static Task WriteAsync<T>(IAsyncEnumerable<SseItem<T>> source, Stream destination, Action<SseItem<T>,IBufferWriter<byte>> itemFormatter, CancellationToken cancellationToken = default);
}
