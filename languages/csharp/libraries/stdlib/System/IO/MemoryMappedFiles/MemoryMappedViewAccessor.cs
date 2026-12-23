using System.IO.MemoryMappedFiles;

/// <summary>Represents a randomly accessed view of a memory-mapped file.</summary>
public class MemoryMappedViewAccessor : UnmanagedMemoryAccessor {

  /// <summary>Gets the number of bytes by which the starting position of this view is offset from the beginning of the memory-mapped file.</summary>
  /// <exception cref="T:System.InvalidOperationException">The object from which this instance was created is `null`.</exception>
  /// <returns>The number of bytes between the starting position of this view and the beginning of the memory-mapped file.</returns>
  public long PointerOffset { get; }

  /// <summary>Gets a handle to the view of a memory-mapped file.</summary>
  /// <returns>A wrapper for the operating system's handle to the view of the file.</returns>
  public SafeMemoryMappedViewHandle SafeMemoryMappedViewHandle { get; }

  /// <summary>Clears all buffers for this view and causes any buffered data to be written to the underlying file.</summary>
  /// <exception cref="T:System.ObjectDisposedException">Methods were called after the accessor was closed.</exception>
  public void Flush();
}
