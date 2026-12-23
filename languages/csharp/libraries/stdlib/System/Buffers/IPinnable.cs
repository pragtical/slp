using System.Buffers;

/// <summary>Provides a mechanism for pinning and unpinning objects to prevent the garbage collector from moving them.</summary>
public interface IPinnable {

  /// <summary>Pins a block of memory.</summary>
  /// <param name="elementIndex">The offset to the element within the memory buffer to which the returned `System.Buffers.MemoryHandle` points.</param>
  /// <returns>A handle to the block of memory.</returns>
  public MemoryHandle Pin(int elementIndex);

  /// <summary>Frees a block of pinned memory.</summary>
  public void Unpin();
}
