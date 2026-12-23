using System.Threading.Channels;

/// <summary>Provides a base class for reading from a channel.</summary>
public class ChannelReader<T> {

  /// <summary>Gets a value that indicates whether `System.Threading.Channels.ChannelReader.Count` is available for use on this `System.Threading.Channels.ChannelReader` instance.</summary>
  public bool CanCount { get; }

  /// <summary>Gets a value that indicates whether `System.Threading.Channels.ChannelReader.TryPeek(@)` is available for use on this `System.Threading.Channels.ChannelReader` instance.</summary>
  /// <returns>`true` if peeking is supported by this channel instance; `false` otherwise.</returns>
  public bool CanPeek { get; }

  /// <summary>Gets a `System.Threading.Tasks.Task` that completes when no more data will ever be available to be read from this channel.</summary>
  public Task Completion { get; }

  /// <summary>Gets the current number of items available from this channel reader.</summary>
  /// <exception cref="T:System.NotSupportedException">Counting is not supported on this instance.</exception>
  public int Count { get; }

  /// <summary>Asynchronously reads an item from the channel.</summary>
  /// <param name="cancellationToken">A `System.Threading.CancellationToken` used to cancel the read operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A `System.Threading.Tasks.ValueTask` that represents the asynchronous read operation.</returns>
  public ValueTask<T> ReadAsync(CancellationToken cancellationToken = default);

  /// <summary>Creates an `System.Collections.Generic.IAsyncEnumerable` that enables reading all of the data from the channel.</summary>
  /// <param name="cancellationToken">The cancellation token to use to cancel the enumeration. If data is immediately ready for reading, then that data may be yielded even after cancellation has been requested.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The created async enumerable.</returns>
  public IAsyncEnumerable<T> ReadAllAsync(CancellationToken cancellationToken = default);

  /// <summary>Attempts to peek at an item from the channel.</summary>
  /// <param name="item">The peeked item, or a default value if no item could be peeked.</param>
  /// <returns>`true` if an item was read; otherwise, `false`.</returns>
  public bool TryPeek(out T item);

  /// <summary>Attempts to read an item from the channel.</summary>
  /// <param name="item">The read item, or a default value if no item could be read.</param>
  /// <returns>`true` if an item was read; otherwise, `false`.</returns>
  public bool TryRead(out T item);

  /// <summary>Returns a `System.Threading.Tasks.ValueTask` that will complete when data is available to read.</summary>
  /// <param name="cancellationToken">A `System.Threading.CancellationToken` used to cancel the wait operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A `System.Threading.Tasks.ValueTask` that will complete with a `true` result when data is available to read or with a `false` result when no further data will ever be available to be read due to the channel completing successfully. If the channel completes with an exception, the task will also complete with an exception.</returns>
  public ValueTask<bool> WaitToReadAsync(CancellationToken cancellationToken = default);
}
