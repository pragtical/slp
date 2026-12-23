using System.Buffers;

/// <summary>Represents an output sink into which `T` data can be written.</summary>
public interface IBufferWriter<T> {

  /// <summary>Notifies the `System.Buffers.IBufferWriter` that `count` data items were written to the output `System.Span` or `System.Memory`.</summary>
  /// <param name="count">The number of data items written to the `System.Span` or `System.Memory`.</param>
  public void Advance(int count);

  /// <summary>Returns a `System.Memory` to write to that is at least the requested size (specified by `sizeHint`).</summary>
  /// <param name="sizeHint">The minimum length of the returned `System.Memory`. If 0, a non-empty buffer is returned.</param>
  /// <exception cref="T:System.OutOfMemoryException">The requested buffer size is not available.</exception>
  /// <returns>A `System.Memory` of at least the size `sizeHint`. If `sizeHint` is 0, returns a non-empty buffer.</returns>
  public Memory<T> GetMemory(int sizeHint = 0);

  /// <summary>Returns a `System.Span` to write to that is at least the requested size (specified by `sizeHint`).</summary>
  /// <param name="sizeHint">The minimum length of the returned `System.Span`. If 0, a non-empty buffer is returned.</param>
  /// <returns>A `System.Span` of at least the size `sizeHint`. If `sizeHint` is 0, returns a non-empty buffer.</returns>
  public Span<T> GetSpan(int sizeHint = 0);
}
