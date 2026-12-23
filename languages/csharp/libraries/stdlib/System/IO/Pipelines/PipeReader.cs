using System.IO.Pipelines;

/// <summary>Defines a class that provides access to a read side of pipe.</summary>
public class PipeReader {

  /// <summary>Moves forward the pipeline's read cursor to after the consumed data, marking the data as processed.</summary>
  /// <param name="consumed">Marks the extent of the data that has been successfully processed.</param>
  public void AdvanceTo(SequencePosition consumed);

  /// <summary>Moves forward the pipeline's read cursor to after the consumed data, marking the data as processed, read and examined.</summary>
  /// <param name="consumed">Marks the extent of the data that has been successfully processed.</param>
  /// <param name="examined">Marks the extent of the data that has been read and examined.</param>
  public void AdvanceTo(SequencePosition consumed, SequencePosition examined);

  /// <summary>Returns a `System.IO.Stream` representation of the `System.IO.Pipelines.PipeReader`.</summary>
  /// <param name="leaveOpen">An optional flag that indicates whether disposing the returned `System.IO.Stream` leaves `System.IO.Pipelines.PipeReader` open (`true`) or completes `System.IO.Pipelines.PipeReader` (`false`).</param>
  /// <returns>A stream that represents the `System.IO.Pipelines.PipeReader`.</returns>
  public Stream AsStream(bool leaveOpen = false);

  /// <summary>Cancels the pending `System.IO.Pipelines.PipeReader.ReadAsync(System.Threading.CancellationToken)` operation without causing it to throw and without completing the `System.IO.Pipelines.PipeReader`. If there is no pending operation, this cancels the next operation.</summary>
  public void CancelPendingRead();

  /// <summary>Signals to the producer that the consumer is done reading.</summary>
  /// <param name="exception">Optional `System.Exception` indicating a failure that's causing the pipeline to complete.</param>
  public void Complete(Exception exception = default);

  /// <summary>Marks the current pipe reader instance as being complete, meaning no more data will be read from it.</summary>
  /// <param name="exception">An optional exception that indicates the failure that caused the reader to complete.</param>
  /// <returns>A value task that represents the asynchronous complete operation.</returns>
  public ValueTask CompleteAsync(Exception exception = default);

  /// <summary>Asynchronously reads the bytes from the `System.IO.Pipelines.PipeReader` and writes them to the specified `System.IO.Pipelines.PipeWriter`, using a specified cancellation token.</summary>
  /// <param name="destination">The pipe writer to which the contents of the current stream will be copied.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous copy operation.</returns>
  public Task CopyToAsync(PipeWriter destination, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously reads the bytes from the `System.IO.Pipelines.PipeReader` and writes them to the specified stream, using a specified cancellation token.</summary>
  /// <param name="destination">The stream to which the contents of the current stream will be copied.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous copy operation.</returns>
  public Task CopyToAsync(Stream destination, CancellationToken cancellationToken = default);

  /// <summary>Creates a `System.IO.Pipelines.PipeReader` wrapping the specified `System.Buffers.ReadOnlySequence`.</summary>
  /// <param name="sequence">The sequence to wrap.</param>
  /// <returns>A `System.IO.Pipelines.PipeReader` that wraps the `System.Buffers.ReadOnlySequence`.</returns>
  public static PipeReader Create(ReadOnlySequence<byte> sequence);

  /// <summary>Creates a `System.IO.Pipelines.PipeReader` wrapping the specified `System.IO.Stream`.</summary>
  /// <param name="stream">The stream that the pipe reader will wrap.</param>
  /// <param name="readerOptions">The options to configure the pipe reader.</param>
  /// <returns>A `System.IO.Pipelines.PipeReader` that wraps the `System.IO.Stream`.</returns>
  public static PipeReader Create(Stream stream, StreamPipeReaderOptions readerOptions = default);

  /// <summary>Registers a callback that executes when the `System.IO.Pipelines.PipeWriter` side of the pipe is completed.</summary>
  /// <param name="callback">The callback to register.</param>
  /// <param name="state">The state object to pass to `callback` when it's invoked.</param>
  public void OnWriterCompleted(Action<Exception,object> callback, object state);

  /// <summary>Asynchronously reads a sequence of bytes from the current `System.IO.Pipelines.PipeReader`.</summary>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `default`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A `System.Threading.Tasks.ValueTask` representing the asynchronous read operation.</returns>
  public ValueTask<ReadResult> ReadAsync(CancellationToken cancellationToken = default);

  /// <summary>Asynchronously reads a sequence of bytes from the current `System.IO.Pipelines.PipeReader`.</summary>
  /// <param name="minimumSize">The minimum length that needs to be buffered in order for the call to return.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `default`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A `System.Threading.Tasks.ValueTask` representing the asynchronous read operation.</returns>
  public ValueTask<ReadResult> ReadAtLeastAsync(int minimumSize, CancellationToken cancellationToken = default);

  /// <summary>Attempts to synchronously read data the `System.IO.Pipelines.PipeReader`.</summary>
  /// <param name="result">When this method returns `true`, this value is set to a `System.IO.Pipelines.ReadResult` instance that represents the result of the read call; otherwise, this value is set to `default`.</param>
  /// <returns>`true` if data was available, or if the call was canceled or the writer was completed; otherwise, `false`.</returns>
  public bool TryRead(out ReadResult result);
}
