using System.Buffers;

/// <summary>Represents a pool of memory blocks.</summary>
public class MemoryPool<T> {

  /// <summary>Gets the maximum buffer size supported by this pool.</summary>
  /// <returns>The maximum buffer size supported by this pool.</returns>
  public int MaxBufferSize { get; }

  /// <summary>Gets a singleton instance of a memory pool based on arrays.</summary>
  /// <returns>A singleton instance of a memory pool.</returns>
  public static MemoryPool<T> Shared { get; }

  /// <summary>Frees all resources used by the memory pool.</summary>
  public void Dispose();

  /// <summary>Returns a memory block capable of holding at least `minBufferSize` elements of T.</summary>
  /// <param name="minBufferSize">The minimum number of elements of `T` that the memory pool can hold. A value of -1 returns a memory pool set to the default size for the pool.</param>
  /// <returns>A memory block capable of holding at least `minBufferSize` elements of T.</returns>
  public IMemoryOwner<T> Rent(int minBufferSize = -1);
}
