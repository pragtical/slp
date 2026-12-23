using System.IO.Pipelines;

/// <summary>Represents a set of `System.IO.Pipelines.Pipe` options.</summary>
public class PipeOptions {

  /// <summary>Gets the default instance of `System.IO.Pipelines.PipeOptions`.</summary>
  /// <returns>A `System.IO.Pipelines.PipeOptions` object initialized with default parameters.</returns>
  public static PipeOptions Default { get; }

  /// <summary>Gets the minimum size of the segment requested from the `System.IO.Pipelines.PipeOptions.Pool`.</summary>
  /// <returns>The minimum size of the segment requested from the `System.IO.Pipelines.PipeOptions.Pool`.</returns>
  public int MinimumSegmentSize { get; }

  /// <summary>Gets the number of bytes in the `System.IO.Pipelines.Pipe` when `System.IO.Pipelines.PipeWriter.FlushAsync(System.Threading.CancellationToken)` starts blocking. A value of zero prevents `System.IO.Pipelines.PipeWriter.FlushAsync(System.Threading.CancellationToken)` from ever blocking, effectively making the number of bytes in the `System.IO.Pipelines.Pipe` unlimited.</summary>
  /// <returns>The number of bytes in the `System.IO.Pipelines.Pipe` when `System.IO.Pipelines.PipeWriter.FlushAsync(System.Threading.CancellationToken)` starts blocking.</returns>
  public long PauseWriterThreshold { get; }

  /// <summary>Gets the `System.Buffers.MemoryPool` object used for buffer management.</summary>
  /// <returns>A pool of memory blocks used for buffer management.</returns>
  public MemoryPool<byte> Pool { get; }

  /// <summary>Gets the `System.IO.Pipelines.PipeScheduler` used to execute `System.IO.Pipelines.PipeReader` callbacks and async continuations.</summary>
  /// <returns>A `System.IO.Pipelines.PipeScheduler` that is used to execute `System.IO.Pipelines.PipeReader` callbacks and async continuations.</returns>
  public PipeScheduler ReaderScheduler { get; }

  /// <summary>Gets the number of bytes in the `System.IO.Pipelines.Pipe` when `System.IO.Pipelines.PipeWriter.FlushAsync(System.Threading.CancellationToken)` stops blocking.</summary>
  /// <returns>The number of bytes in the `System.IO.Pipelines.Pipe` when `System.IO.Pipelines.PipeWriter.FlushAsync(System.Threading.CancellationToken)` stops blocking.</returns>
  public long ResumeWriterThreshold { get; }

  /// <summary>Gets a value that determines if asynchronous callbacks and continuations should be executed on the `System.Threading.SynchronizationContext` they were captured on. This takes precedence over the schedulers specified in `System.IO.Pipelines.PipeOptions.ReaderScheduler` and `System.IO.Pipelines.PipeOptions.WriterScheduler`.</summary>
  /// <returns>`true` if asynchronous callbacks and continuations should be executed on the `System.Threading.SynchronizationContext` they were captured on; otherwise, `false`.</returns>
  public bool UseSynchronizationContext { get; }

  /// <summary>Gets the `System.IO.Pipelines.PipeScheduler` used to execute `System.IO.Pipelines.PipeWriter` callbacks and async continuations.</summary>
  /// <returns>A `System.IO.Pipelines.PipeScheduler` object used to execute `System.IO.Pipelines.PipeWriter` callbacks and async continuations.</returns>
  public PipeScheduler WriterScheduler { get; }

  /// <summary>Initializes a new instance of the `System.IO.Pipelines.PipeOptions` class with the specified parameters.</summary>
  /// <param name="pool">The pool of memory blocks to be used for buffer management.</param>
  /// <param name="readerScheduler">The `System.IO.Pipelines.PipeScheduler` to be used to execute `System.IO.Pipelines.PipeReader` callbacks and async continuations.</param>
  /// <param name="writerScheduler">The `System.IO.Pipelines.PipeScheduler` used to execute `System.IO.Pipelines.PipeWriter` callbacks and async continuations.</param>
  /// <param name="pauseWriterThreshold">The number of bytes in the `System.IO.Pipelines.Pipe` before `System.IO.Pipelines.PipeWriter.FlushAsync(System.Threading.CancellationToken)` starts blocking. A value of zero prevents `System.IO.Pipelines.PipeWriter.FlushAsync(System.Threading.CancellationToken)` from ever blocking, effectively making the number of bytes in the `System.IO.Pipelines.Pipe` unlimited.</param>
  /// <param name="resumeWriterThreshold">The number of bytes in the `System.IO.Pipelines.Pipe` when `System.IO.Pipelines.PipeWriter.FlushAsync(System.Threading.CancellationToken)` stops blocking.</param>
  /// <param name="minimumSegmentSize">The minimum size of the segment requested from `pool`.</param>
  /// <param name="useSynchronizationContext">`true` if asynchronous continuations should be executed on the `System.Threading.SynchronizationContext` they were captured on; `false` otherwise. This takes precedence over the schedulers specified in `System.IO.Pipelines.PipeOptions.ReaderScheduler` and `System.IO.Pipelines.PipeOptions.WriterScheduler`.</param>
  public PipeOptions(MemoryPool<byte> pool = default, PipeScheduler readerScheduler = default, PipeScheduler writerScheduler = default, long pauseWriterThreshold = -1, long resumeWriterThreshold = -1, int minimumSegmentSize = -1, bool useSynchronizationContext = true);
}
