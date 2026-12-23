using System.IO.Pipelines;

/// <summary>Represents a set of options for controlling the creation of the `System.IO.Pipelines.PipeWriter`.</summary>
public class StreamPipeWriterOptions {

  /// <summary>Gets the value that indicates if the underlying stream should be left open after the `System.IO.Pipelines.PipeWriter` completes.</summary>
  /// <returns>`true` if the underlying stream should be left open after the `System.IO.Pipelines.PipeWriter` completes; otherwise, `false`.</returns>
  public bool LeaveOpen { get; }

  /// <summary>Gets the minimum buffer size to use when renting memory from the `System.IO.Pipelines.StreamPipeWriterOptions.Pool`.</summary>
  /// <returns>An integer representing the minimum buffer size.</returns>
  public int MinimumBufferSize { get; }

  /// <summary>Gets the `System.Buffers.MemoryPool` to use when allocating memory.</summary>
  /// <returns>A memory pool instance.</returns>
  public MemoryPool<byte> Pool { get; }

  /// <summary>Initializes a `System.IO.Pipelines.StreamPipeWriterOptions` instance, optionally specifying a memory pool, a minimum buffer size, and whether the underlying stream should be left open after the `System.IO.Pipelines.PipeWriter` completes.</summary>
  /// <param name="pool">The memory pool to use when allocating memory. The default value is `null`.</param>
  /// <param name="minimumBufferSize">The minimum buffer size to use when renting memory from the `pool`. The default value is 4096.</param>
  /// <param name="leaveOpen">`true` to leave the underlying stream open after the `System.IO.Pipelines.PipeWriter` completes; `false` to close it. The default is `false`.</param>
  public StreamPipeWriterOptions(MemoryPool<byte> pool = default, int minimumBufferSize = -1, bool leaveOpen = false);
}
