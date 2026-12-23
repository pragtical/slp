using System.IO.Pipelines;

/// <summary>Represents a set of options for controlling the creation of the `System.IO.Pipelines.PipeReader`.</summary>
public class StreamPipeReaderOptions {

  /// <summary>Gets the minimum buffer size to use when renting memory from the `System.IO.Pipelines.StreamPipeReaderOptions.Pool`.</summary>
  /// <returns>The buffer size.</returns>
  public int BufferSize { get; }

  /// <summary>Gets the value that indicates if the underlying stream should be left open after the `System.IO.Pipelines.PipeReader` completes.</summary>
  /// <returns>`true` if the underlying stream should be left open after the `System.IO.Pipelines.PipeReader` completes; otherwise, `false`.</returns>
  public bool LeaveOpen { get; }

  /// <summary>Gets the threshold of remaining bytes in the buffer before a new buffer is allocated.</summary>
  /// <returns>The minimum read size.</returns>
  public int MinimumReadSize { get; }

  /// <summary>Gets the `System.Buffers.MemoryPool` to use when allocating memory.</summary>
  /// <returns>A memory pool instance.</returns>
  public MemoryPool<byte> Pool { get; }

  /// <summary>Gets the value that indicates if reads with an empty buffer should be issued to the underlying stream, in order to wait for data to arrive before allocating memory.</summary>
  /// <returns>`true` if reads with an empty buffer should be issued to the underlying stream before allocating memory; otherwise, `false`.</returns>
  public bool UseZeroByteReads { get; }

  /// <summary>Initializes a `System.IO.Pipelines.StreamPipeReaderOptions` instance, optionally specifying a memory pool, a minimum buffer size, a minimum read size, and whether the underlying stream should be left open after the `System.IO.Pipelines.PipeReader` completes.</summary>
  /// <param name="pool">The memory pool to use when allocating memory. The default value is `null`.</param>
  /// <param name="bufferSize">The minimum buffer size to use when renting memory from the `pool`. The default value is 4096.</param>
  /// <param name="minimumReadSize">The threshold of remaining bytes in the buffer before a new buffer is allocated. The default value is 1024.</param>
  /// <param name="leaveOpen">`true` to leave the underlying stream open after the `System.IO.Pipelines.PipeReader` completes; `false` to close it. The default is `false`.</param>
  public StreamPipeReaderOptions(MemoryPool<byte> pool, int bufferSize, int minimumReadSize, bool leaveOpen);

  /// <summary>Initializes a `System.IO.Pipelines.StreamPipeReaderOptions` instance, optionally specifying a memory pool, a minimum buffer size, a minimum read size, and whether the underlying stream should be left open after the `System.IO.Pipelines.PipeReader` completes.</summary>
  /// <param name="pool">The memory pool to use when allocating memory. The default value is `null`.</param>
  /// <param name="bufferSize">The minimum buffer size to use when renting memory from the `pool`. The default value is 4096.</param>
  /// <param name="minimumReadSize">The threshold of remaining bytes in the buffer before a new buffer is allocated. The default value is 1024.</param>
  /// <param name="leaveOpen">`true` to leave the underlying stream open after the `System.IO.Pipelines.PipeReader` completes; `false` to close it. The default is `false`.</param>
  /// <param name="useZeroByteReads">`true` if reads with an empty buffer should be issued to the underlying stream before allocating memory; otherwise, `false`.</param>
  public StreamPipeReaderOptions(MemoryPool<byte> pool = default, int bufferSize = -1, int minimumReadSize = -1, bool leaveOpen = false, bool useZeroByteReads = false);
}
