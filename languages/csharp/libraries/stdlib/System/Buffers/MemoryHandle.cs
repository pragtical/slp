using System.Buffers;

/// <summary>Provides a memory handle for a block of memory.</summary>
public struct MemoryHandle {

  /// <summary>Returns a pointer to the memory block.</summary>
  /// <returns>A pointer to the memory block.</returns>
  public void* Pointer { get; }

  /// <summary>Creates a new memory handle for the block of memory.</summary>
  /// <param name="pointer">A pointer to memory.</param>
  /// <param name="handle">A handle used to pin array buffers.</param>
  /// <param name="pinnable">A reference to a manually managed object, or `default` if there is no memory manager.</param>
  public MemoryHandle(void* pointer, GCHandle handle = default, IPinnable pinnable = default);

  /// <summary>Frees the pinned handle and releases the `System.Buffers.IPinnable` instance.</summary>
  public void Dispose();
}
