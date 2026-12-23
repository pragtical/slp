using System.IO.Pipelines;

/// <summary>Result returned by `System.IO.Pipelines.PipeWriter.FlushAsync(System.Threading.CancellationToken)` call.</summary>
public struct FlushResult {

  /// <summary>Gets a value that indicates whether the current `System.IO.Pipelines.PipeWriter.FlushAsync(System.Threading.CancellationToken)` operation was canceled by `System.IO.Pipelines.PipeWriter.CancelPendingFlush`.</summary>
  /// <returns>`true` if the current `System.IO.Pipelines.PipeWriter.FlushAsync(System.Threading.CancellationToken)` operation was canceled by `System.IO.Pipelines.PipeWriter.CancelPendingFlush`; otherwise, `false`.</returns>
  public bool IsCanceled { get; }

  /// <summary>Gets a value that indicates the reader is no longer reading data written to the `System.IO.Pipelines.PipeWriter`.</summary>
  /// <returns>`true` if the reader is no longer reading data written to the `System.IO.Pipelines.PipeWriter`; otherwise, `false`.</returns>
  public bool IsCompleted { get; }

  /// <summary>Initializes a new instance of `System.IO.Pipelines.FlushResult` struct setting the `System.IO.Pipelines.FlushResult.IsCanceled` and `System.IO.Pipelines.FlushResult.IsCompleted` flags.</summary>
  /// <param name="isCanceled">`true` to indicate the current `System.IO.Pipelines.PipeWriter.FlushAsync(System.Threading.CancellationToken)` operation that produced this `System.IO.Pipelines.FlushResult` was canceled by `System.IO.Pipelines.PipeWriter.CancelPendingFlush`; otherwise, `false`.</param>
  /// <param name="isCompleted">`true` to indicate the reader is no longer reading data written to the `System.IO.Pipelines.PipeWriter`.</param>
  public FlushResult(bool isCanceled, bool isCompleted);
}
