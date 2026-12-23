using System.IO.Pipelines;

/// <summary>Represents the result of a `System.IO.Pipelines.PipeReader.ReadAsync(System.Threading.CancellationToken)` call.</summary>
public struct ReadResult {

  /// <summary>Gets the `System.Buffers.ReadOnlySequence` that was read.</summary>
  /// <returns>A read-only sequence containing the bytes of data that were read in the `System.IO.Pipelines.PipeReader.ReadAsync(System.Threading.CancellationToken)` call.</returns>
  public ReadOnlySequence<byte> Buffer { get; }

  /// <summary>Gets a value that indicates whether the current `System.IO.Pipelines.PipeReader.ReadAsync(System.Threading.CancellationToken)` operation was canceled by `System.IO.Pipelines.PipeReader.CancelPendingRead`.</summary>
  /// <returns>`true` if the `System.IO.Pipelines.PipeReader.ReadAsync(System.Threading.CancellationToken)` operation that produced this `System.IO.Pipelines.ReadResult` was canceled by `System.IO.Pipelines.PipeReader.CancelPendingRead`; otherwise, `false`.</returns>
  public bool IsCanceled { get; }

  /// <summary>Gets a value that indicates whether the end of the data stream has been reached.</summary>
  /// <returns>`true` if the end of the data stream has been reached; otherwise, `false`.</returns>
  public bool IsCompleted { get; }

  /// <summary>Creates a new instance of `System.IO.Pipelines.ReadResult` setting `System.IO.Pipelines.ReadResult.IsCanceled` and `System.IO.Pipelines.ReadResult.IsCompleted` flags.</summary>
  /// <param name="buffer">The read-only sequence containing the bytes of data that were read in the `System.IO.Pipelines.PipeReader.ReadAsync(System.Threading.CancellationToken)` call.</param>
  /// <param name="isCanceled">A flag that indicates if the `System.IO.Pipelines.PipeReader.ReadAsync(System.Threading.CancellationToken)` operation that produced this `System.IO.Pipelines.ReadResult` was canceled by `System.IO.Pipelines.PipeReader.CancelPendingRead`.</param>
  /// <param name="isCompleted">A flag that indicates whether the end of the data stream has been reached.</param>
  public ReadResult(ReadOnlySequence<byte> buffer, bool isCanceled, bool isCompleted);
}
