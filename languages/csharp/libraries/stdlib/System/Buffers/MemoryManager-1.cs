using System.Buffers;

/// <summary>An abstract base class that is used to replace the implementation of `System.Memory`.</summary>
public class MemoryManager<T> {

  /// <summary>Gets the memory block handled by this `System.Buffers.MemoryManager`.</summary>
  /// <returns>The memory block handled by this `System.Buffers.MemoryManager`.</returns>
  public Memory<T> Memory { get; }

  /// <summary>Returns a memory span that wraps the underlying memory buffer.</summary>
  /// <returns>A memory span that wraps the underlying memory buffer.</returns>
  public Span<T> GetSpan();

  /// <summary>Returns a handle to the memory that has been pinned and whose address can be taken.</summary>
  /// <param name="elementIndex">The offset to the element in the memory buffer at which the returned `System.Buffers.MemoryHandle` points.</param>
  /// <returns>A handle to the memory that has been pinned.</returns>
  public MemoryHandle Pin(int elementIndex = 0);

  /// <summary>Unpins pinned memory so that the garbage collector is free to move it.</summary>
  public void Unpin();
}
