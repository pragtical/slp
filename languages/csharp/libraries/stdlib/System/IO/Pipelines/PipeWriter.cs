using System.IO.Pipelines;

/// <summary>Defines a class that provides a pipeline to which data can be written.</summary>
public class PipeWriter {

  /// <summary>Gets a value that indicates whether the current `System.IO.Pipelines.PipeWriter` supports reporting the count of unflushed bytes.</summary>
  /// <returns>`true`If a class derived from `System.IO.Pipelines.PipeWriter` does not support getting the unflushed bytes, calls to `System.IO.Pipelines.PipeWriter.UnflushedBytes` throw `System.NotImplementedException`.</returns>
  public bool CanGetUnflushedBytes { get; }

  /// <summary>When overridden in a derived class, gets the count of unflushed bytes within the current writer.</summary>
  /// <exception cref="T:System.NotImplementedException">The `System.IO.Pipelines.PipeWriter` does not support getting the unflushed byte count.</exception>
  public long UnflushedBytes { get; }

  /// <summary>Notifies the `System.IO.Pipelines.PipeWriter` that `bytes` bytes were written to the output `System.Span` or `System.Memory`. You must call `System.IO.Pipelines.PipeWriter.GetSpan(System.Int32)` or `System.IO.Pipelines.PipeWriter.GetMemory(System.Int32)` again and use the returned buffer to continue writing more data after calling `System.IO.Pipelines.PipeWriter.Advance(System.Int32)`; you cannot write to a previously acquired buffer.</summary>
  /// <param name="bytes">The number of bytes written to the `System.Span` or `System.Memory`.</param>
  public void Advance(int bytes);

  /// <summary>Returns a `System.IO.Stream` representation of the `System.IO.Pipelines.PipeWriter`.</summary>
  /// <param name="leaveOpen">An optional flag that indicates whether disposing the returned `System.IO.Stream` leaves `System.IO.Pipelines.PipeReader` open (`true`) or completes `System.IO.Pipelines.PipeReader` (`false`).</param>
  /// <returns>A stream that represents the `System.IO.Pipelines.PipeWriter`.</returns>
  public Stream AsStream(bool leaveOpen = false);

  /// <summary>Cancels the pending `System.IO.Pipelines.PipeWriter.FlushAsync(System.Threading.CancellationToken)` or `System.IO.Pipelines.PipeWriter.WriteAsync(System.ReadOnlyMemory{System.Byte},System.Threading.CancellationToken)` operation without causing the operation to throw and without completing the `System.IO.Pipelines.PipeWriter`. If there is no pending operation, this cancels the next operation.</summary>
  public void CancelPendingFlush();

  /// <summary>Marks the `System.IO.Pipelines.PipeWriter` as being complete, meaning no more items will be written to it.</summary>
  /// <param name="exception">Optional `System.Exception` indicating a failure that's causing the pipeline to complete.</param>
  public void Complete(Exception exception = default);

  /// <summary>Marks the current pipe writer instance as being complete, meaning no more data will be written to it.</summary>
  /// <param name="exception">An optional exception that indicates the failure that caused the pipeline to complete.</param>
  /// <returns>A value task that represents the asynchronous complete operation.</returns>
  public ValueTask CompleteAsync(Exception exception = default);

  /// <summary>Creates a `System.IO.Pipelines.PipeWriter` wrapping the specified `System.IO.Stream`.</summary>
  /// <param name="stream">The stream that the pipe writer will wrap.</param>
  /// <param name="writerOptions">The options to configure the pipe writer.</param>
  /// <returns>A `System.IO.Pipelines.PipeWriter` that wraps the `System.IO.Stream`.</returns>
  public static PipeWriter Create(Stream stream, StreamPipeWriterOptions writerOptions = default);

  /// <summary>Makes bytes written available to `System.IO.Pipelines.PipeReader` and runs `System.IO.Pipelines.PipeReader.ReadAsync(System.Threading.CancellationToken)` continuation.</summary>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents and wraps the asynchronous flush operation.</returns>
  public ValueTask<FlushResult> FlushAsync(CancellationToken cancellationToken = default);

  /// <summary>Returns a `System.Memory` to write to that is at least the requested size, as specified by the `sizeHint` parameter.</summary>
  /// <param name="sizeHint">The minimum length of the returned `System.Memory`. If 0, a non-empty memory buffer of arbitrary size is returned.</param>
  /// <exception cref="T:System.OutOfMemoryException">The requested buffer size is not available.</exception>
  /// <returns>A memory buffer of at least `sizeHint` bytes. If `sizeHint` is 0, returns a non-empty buffer of arbitrary size.</returns>
  public Memory<byte> GetMemory(int sizeHint = 0);

  /// <summary>Returns a `System.Span` to write to that is at least the requested size, as specified by the `sizeHint` parameter.</summary>
  /// <param name="sizeHint">The minimum length of the returned `System.Span`. If 0, a non-empty buffer of arbitrary size is returned.</param>
  /// <exception cref="T:System.OutOfMemoryException">The requested buffer size is not available.</exception>
  /// <returns>A buffer of at least `sizeHint` bytes. If `sizeHint` is 0, returns a non-empty buffer of arbitrary size.</returns>
  public Span<byte> GetSpan(int sizeHint = 0);

  /// <summary>Registers a callback that executes when the `System.IO.Pipelines.PipeReader` side of the pipe is completed.</summary>
  /// <param name="callback">The callback to register.</param>
  /// <param name="state">The state object to pass to `callback` when it's invoked.</param>
  public void OnReaderCompleted(Action<Exception,object> callback, object state);

  /// <summary>Writes the specified byte memory range to the pipe and makes data accessible to the `System.IO.Pipelines.PipeReader`.</summary>
  /// <param name="source">The read-only byte memory region to write.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation, and wraps the flush asynchronous operation.</returns>
  public ValueTask<FlushResult> WriteAsync(ReadOnlyMemory<byte> source, CancellationToken cancellationToken = default);
}
