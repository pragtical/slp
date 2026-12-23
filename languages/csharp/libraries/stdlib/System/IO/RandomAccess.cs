using System.IO;

/// <summary>Provides offset-based APIs for reading and writing files in a thread-safe manner.</summary>
public class RandomAccess {

  /// <summary>Flushes the operating system buffers for the given file to disk.</summary>
  /// <param name="handle">The file handle.</param>
  /// <exception cref="T:System.ArgumentNullException">`handle` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`handle` is invalid.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The file is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  public static void FlushToDisk(SafeFileHandle handle);

  /// <summary>Gets the length of the file in bytes.</summary>
  /// <param name="handle">The file handle.</param>
  /// <exception cref="T:System.ArgumentNullException">`handle` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`handle` is invalid.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The file is closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The file does not support seeking (pipe or socket).</exception>
  /// <returns>A long value representing the length of the file in bytes.</returns>
  public static long GetLength(SafeFileHandle handle);

  /// <summary>Reads a sequence of bytes from given file at given offset.</summary>
  /// <param name="handle">The file handle.</param>
  /// <param name="buffers">A list of memory buffers. When this method returns, the contents of the buffers are replaced by the bytes read from the file.</param>
  /// <param name="fileOffset">The file position to read from.</param>
  /// <exception cref="T:System.ArgumentNullException">`handle` or `buffers` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`handle` is invalid.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The file is closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The file does not support seeking (pipe or socket).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`fileOffset` is negative.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`handle` was not opened for reading.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <returns>The total number of bytes read into the buffers. This can be less than the number of bytes allocated in the buffers if that many bytes are not currently available, or zero (0) if the end of the file has been reached.</returns>
  public static long Read(SafeFileHandle handle, IReadOnlyList<Memory<byte>> buffers, long fileOffset);

  /// <summary>Reads a sequence of bytes from given file at given offset.</summary>
  /// <param name="handle">The file handle.</param>
  /// <param name="buffer">A region of memory. When this method returns, the contents of this region are replaced by the bytes read from the file.</param>
  /// <param name="fileOffset">The file position to read from.</param>
  /// <exception cref="T:System.ArgumentNullException">`handle` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`handle` is invalid.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The file is closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The file does not support seeking (pipe or socket).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`fileOffset` is negative.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`handle` was not opened for reading.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <returns>The total number of bytes read into the buffer. This can be less than the number of bytes allocated in the buffer if that many bytes are not currently available, or zero (0) if the end of the file has been reached.</returns>
  public static int Read(SafeFileHandle handle, Span<byte> buffer, long fileOffset);

  /// <summary>Reads a sequence of bytes from given file at given offset.</summary>
  /// <param name="handle">The file handle.</param>
  /// <param name="buffers">A list of memory buffers. When this method returns, the contents of these buffers are replaced by the bytes read from the file.</param>
  /// <param name="fileOffset">The file position to read from.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`handle` or `buffers` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`handle` is invalid.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The file is closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The file does not support seeking (pipe or socket).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`fileOffset` is negative.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`handle` was not opened for reading.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The total number of bytes read into the buffers. This can be less than the number of bytes allocated in the buffers if that many bytes are not currently available, or zero (0) if the end of the file has been reached.</returns>
  public static ValueTask<long> ReadAsync(SafeFileHandle handle, IReadOnlyList<Memory<byte>> buffers, long fileOffset, CancellationToken cancellationToken = default);

  /// <summary>Reads a sequence of bytes from given file at given offset.</summary>
  /// <param name="handle">The file handle.</param>
  /// <param name="buffer">A region of memory. When this method returns, the contents of this region are replaced by the bytes read from the file.</param>
  /// <param name="fileOffset">The file position to read from.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`handle` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`handle` is invalid.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The file is closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The file does not support seeking (pipe or socket).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`fileOffset` is negative.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`handle` was not opened for reading.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The total number of bytes read into the buffer. This can be less than the number of bytes allocated in the buffer if that many bytes are not currently available, or zero (0) if the end of the file has been reached.</returns>
  public static ValueTask<int> ReadAsync(SafeFileHandle handle, Memory<byte> buffer, long fileOffset, CancellationToken cancellationToken = default);

  /// <summary>Sets the length of the file to the given value.</summary>
  /// <param name="handle">The file handle.</param>
  /// <param name="length">The length of the file in bytes.</param>
  /// <exception cref="T:System.ArgumentNullException">`handle` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`handle` is invalid.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The file is closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The file does not support seeking (pipe or socket).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`length` is negative.</exception>
  public static void SetLength(SafeFileHandle handle, long length);

  /// <summary>Writes a sequence of bytes from given buffers to given file at given offset.</summary>
  /// <param name="handle">The file handle.</param>
  /// <param name="buffers">A list of memory buffers. This method copies the contents of these buffers to the file.</param>
  /// <param name="fileOffset">The file position to write to.</param>
  /// <exception cref="T:System.ArgumentNullException">`handle` or `buffers` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`handle` is invalid.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The file is closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The file does not support seeking (pipe or socket).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`fileOffset` is negative.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`handle` was not opened for writing.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  public static void Write(SafeFileHandle handle, IReadOnlyList<ReadOnlyMemory<byte>> buffers, long fileOffset);

  /// <summary>Writes a sequence of bytes from given buffer to given file at given offset.</summary>
  /// <param name="handle">The file handle.</param>
  /// <param name="buffer">A region of memory. This method copies the contents of this region to the file.</param>
  /// <param name="fileOffset">The file position to write to.</param>
  /// <exception cref="T:System.ArgumentNullException">`handle` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`handle` is invalid.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The file is closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The file does not support seeking (pipe or socket).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`fileOffset` is negative.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`handle` was not opened for writing.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  public static void Write(SafeFileHandle handle, ReadOnlySpan<byte> buffer, long fileOffset);

  /// <summary>Writes a sequence of bytes from given buffers to given file at given offset.</summary>
  /// <param name="handle">The file handle.</param>
  /// <param name="buffers">A list of memory buffers. This method copies the contents of these buffers to the file.</param>
  /// <param name="fileOffset">The file position to write to.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`handle` or `buffers` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`handle` is invalid.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The file is closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The file does not support seeking (pipe or socket).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`fileOffset` is negative.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`handle` was not opened for writing.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task representing the asynchronous completion of the write operation.</returns>
  public static ValueTask WriteAsync(SafeFileHandle handle, IReadOnlyList<ReadOnlyMemory<byte>> buffers, long fileOffset, CancellationToken cancellationToken = default);

  /// <summary>Writes a sequence of bytes from given buffer to given file at given offset.</summary>
  /// <param name="handle">The file handle.</param>
  /// <param name="buffer">A region of memory. This method copies the contents of this region to the file.</param>
  /// <param name="fileOffset">The file position to write to.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`handle` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`handle` is invalid.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The file is closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The file does not support seeking (pipe or socket).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`fileOffset` is negative.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`handle` was not opened for writing.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task representing the asynchronous completion of the write operation.</returns>
  public static ValueTask WriteAsync(SafeFileHandle handle, ReadOnlyMemory<byte> buffer, long fileOffset, CancellationToken cancellationToken = default);
}
