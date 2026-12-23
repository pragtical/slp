using System.Buffers;

/// <summary>Represents a heap-based, array-backed output sink into which `T` data can be written.</summary>
public class ArrayBufferWriter<T> {

  /// <summary>Gets the total amount of space within the underlying buffer.</summary>
  /// <returns>The total capacity of the underlying buffer.</returns>
  public int Capacity { get; }

  /// <summary>Gets the amount of available space that can be written to without forcing the underlying buffer to grow.</summary>
  /// <returns>The space available for writing without forcing the underlying buffer to grow.</returns>
  public int FreeCapacity { get; }

  /// <summary>Gets the amount of data written to the underlying buffer.</summary>
  /// <returns>The amount of data written to the underlying buffer.</returns>
  public int WrittenCount { get; }

  /// <summary>Gets a `System.ReadOnlyMemory` that contains the data written to the underlying buffer so far.</summary>
  /// <returns>The data written to the underlying buffer.</returns>
  public ReadOnlyMemory<T> WrittenMemory { get; }

  /// <summary>Gets a `System.ReadOnlySpan` that contains the data written to the underlying buffer so far.</summary>
  /// <returns>The data written to the underlying buffer.</returns>
  public ReadOnlySpan<T> WrittenSpan { get; }

  /// <summary>Creates an instance of an `System.Buffers.ArrayBufferWriter` to which data can be written, with the default initial capacity.</summary>
  public ArrayBufferWriter();

  /// <summary>Creates an instance of an `System.Buffers.ArrayBufferWriter` to which data can be written, with a specified initial capacity.</summary>
  /// <param name="initialCapacity">The minimum capacity with which to initialize the underlying buffer.</param>
  /// <exception cref="T:System.ArgumentException">`initialCapacity` is less than or equal to 0.</exception>
  public ArrayBufferWriter(int initialCapacity);

  /// <summary>Notifies the `System.Buffers.IBufferWriter` that `count` items were written to the output `System.Span`/`System.Memory`.</summary>
  /// <param name="count">The number of items written.</param>
  /// <exception cref="T:System.ArgumentException">`count` is negative.</exception>
  /// <exception cref="T:System.InvalidOperationException">The method call attempts to advance past the end of the underlying buffer.</exception>
  public void Advance(int count);

  /// <summary>Clears the data written to the underlying buffer.</summary>
  public void Clear();

  /// <summary>Resets the data written to the underlying buffer without zeroing its content.</summary>
  public void ResetWrittenCount();

  /// <summary>Returns a `System.Memory` to write to that is at least the length specified by `sizeHint`.</summary>
  /// <param name="sizeHint">The minimum requested length of the `System.Memory`.</param>
  /// <exception cref="T:System.ArgumentException">`sizeHint` is negative.</exception>
  /// <returns>A `System.Memory` whose length is at least `sizeHint`. If `sizeHint` is not provided or is equal to 0, some non-empty buffer is returned.</returns>
  public Memory<T> GetMemory(int sizeHint = 0);

  /// <summary>Returns a `System.Span` to write to that is at least a specified length.</summary>
  /// <param name="sizeHint">The minimum requested length of the `System.Span`.</param>
  /// <exception cref="T:System.ArgumentException">`sizeHint` is negative.</exception>
  /// <returns>A span of at least `sizeHint` in length. If `sizeHint` is not provided or is equal to 0, some non-empty buffer is returned.</returns>
  public Span<T> GetSpan(int sizeHint = 0);
}
