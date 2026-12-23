using System.IO.MemoryMappedFiles;

/// <summary>Represents a view of a memory-mapped file as a sequentially accessed stream.</summary>
public class MemoryMappedViewStream : UnmanagedMemoryStream {

  /// <summary>Gets the number of bytes by which the starting position of this view is offset from the beginning of the memory-mapped file.</summary>
  /// <exception cref="T:System.InvalidOperationException">The object from which this instance was created is `null`.</exception>
  /// <returns>The number of bytes between the starting position of this view and the beginning of the memory-mapped file.</returns>
  public long PointerOffset { get; }

  /// <summary>Gets a handle to the view of a memory-mapped file.</summary>
  /// <returns>A wrapper for the operating system's handle to the view of the file.</returns>
  public SafeMemoryMappedViewHandle SafeMemoryMappedViewHandle { get; }

  /// <summary>Clears all buffers for this stream and causes any buffered data to be written to the underlying file.</summary>
  public void Flush();

  /// <summary>Sets the length of the current stream.</summary>
  /// <param name="value">The desired length of the current stream in bytes.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not supported.</exception>
  public void SetLength(long value);
}
