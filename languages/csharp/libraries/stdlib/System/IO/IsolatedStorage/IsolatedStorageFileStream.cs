using System.IO.IsolatedStorage;

/// <summary>Exposes a file within isolated storage.</summary>
public class IsolatedStorageFileStream : FileStream {

  /// <summary>Gets a Boolean value indicating whether the file can be read.</summary>
  /// <returns>`true` if an `System.IO.IsolatedStorage.IsolatedStorageFileStream` object can be read; otherwise, `false`.</returns>
  public bool CanRead { get; }

  /// <summary>Gets a Boolean value indicating whether seek operations are supported.</summary>
  /// <returns>`true` if an `System.IO.IsolatedStorage.IsolatedStorageFileStream` object supports seek operations; otherwise, `false`.</returns>
  public bool CanSeek { get; }

  /// <summary>Gets a Boolean value indicating whether you can write to the file.</summary>
  /// <returns>`true` if an `System.IO.IsolatedStorage.IsolatedStorageFileStream` object can be written; otherwise, `false`.</returns>
  public bool CanWrite { get; }

  /// <summary>Gets the file handle for the file that the current `System.IO.IsolatedStorage.IsolatedStorageFileStream` object encapsulates. Accessing this property is not permitted on an `System.IO.IsolatedStorage.IsolatedStorageFileStream` object, and throws an `System.IO.IsolatedStorage.IsolatedStorageException`.</summary>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">The `System.IO.IsolatedStorage.IsolatedStorageFileStream.Handle` property always generates this exception.</exception>
  /// <returns>The file handle for the file that the current `System.IO.IsolatedStorage.IsolatedStorageFileStream` object encapsulates.</returns>
  public IntPtr Handle { get; }

  /// <summary>Gets a Boolean value indicating whether the `System.IO.IsolatedStorage.IsolatedStorageFileStream` object was opened asynchronously or synchronously.</summary>
  /// <returns>`true` if the `System.IO.IsolatedStorage.IsolatedStorageFileStream` object supports asynchronous access; otherwise, `false`.</returns>
  public bool IsAsync { get; }

  /// <summary>Gets the length of the `System.IO.IsolatedStorage.IsolatedStorageFileStream` object.</summary>
  /// <returns>The length of the `System.IO.IsolatedStorage.IsolatedStorageFileStream` object in bytes.</returns>
  public long Length { get; }

  /// <summary>Gets or sets the current position of the current `System.IO.IsolatedStorage.IsolatedStorageFileStream` object.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The position cannot be set to a negative number.</exception>
  /// <returns>The current position of this `System.IO.IsolatedStorage.IsolatedStorageFileStream` object.</returns>
  public long Position { get; set; }

  /// <summary>Gets a `Microsoft.Win32.SafeHandles.SafeFileHandle` object that represents the operating system file handle for the file that the current `System.IO.IsolatedStorage.IsolatedStorageFileStream` object encapsulates.</summary>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">The `System.IO.IsolatedStorage.IsolatedStorageFileStream.SafeFileHandle` property always generates this exception.</exception>
  /// <returns>A `Microsoft.Win32.SafeHandles.SafeFileHandle` object that represents the operating system file handle for the file that the current `System.IO.IsolatedStorage.IsolatedStorageFileStream` object encapsulates.</returns>
  public SafeFileHandle SafeFileHandle { get; }

  /// <summary>Initializes a new instance of an `System.IO.IsolatedStorage.IsolatedStorageFileStream` object giving access to the file designated by `path` in the specified `mode`.</summary>
  /// <param name="path">The relative path of the file within isolated storage.</param>
  /// <param name="mode">One of the `System.IO.FileMode` values.</param>
  /// <exception cref="T:System.ArgumentException">The `path` is badly formed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `path` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The directory in `path` does not exist.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">No file was found and the `mode` is set to `System.IO.FileMode.Open`</exception>
  public IsolatedStorageFileStream(string path, FileMode mode);

  /// <summary>Initializes a new instance of the `System.IO.IsolatedStorage.IsolatedStorageFileStream` class giving access to the file designated by `path`, in the specified `mode`, with the kind of `access` requested.</summary>
  /// <param name="path">The relative path of the file within isolated storage.</param>
  /// <param name="mode">One of the `System.IO.FileMode` values.</param>
  /// <param name="access">A bitwise combination of the `System.IO.FileAccess` values.</param>
  /// <exception cref="T:System.ArgumentException">The `path` is badly formed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `path` is `null`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">No file was found and the `mode` is set to `System.IO.FileMode.Open`.</exception>
  public IsolatedStorageFileStream(string path, FileMode mode, FileAccess access);

  /// <summary>Initializes a new instance of the `System.IO.IsolatedStorage.IsolatedStorageFileStream` class giving access to the file designated by `path`, in the specified `mode`, with the specified file `access`, using the file sharing mode specified by `share`.</summary>
  /// <param name="path">The relative path of the file within isolated storage.</param>
  /// <param name="mode">One of the `System.IO.FileMode` values.</param>
  /// <param name="access">A bitwise combination of the `System.IO.FileAccess` values.</param>
  /// <param name="share">A bitwise combination of the `System.IO.FileShare` values.</param>
  /// <exception cref="T:System.ArgumentException">The `path` is badly formed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `path` is `null`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">No file was found and the `mode` is set to `System.IO.FileMode.Open`.</exception>
  public IsolatedStorageFileStream(string path, FileMode mode, FileAccess access, FileShare share);

  /// <summary>Initializes a new instance of the `System.IO.IsolatedStorage.IsolatedStorageFileStream` class giving access to the file designated by `path`, in the specified `mode`, with the specified file `access`, using the file sharing mode specified by `share`, with the `bufferSize` specified.</summary>
  /// <param name="path">The relative path of the file within isolated storage.</param>
  /// <param name="mode">One of the `System.IO.FileMode` values.</param>
  /// <param name="access">A bitwise combination of the `System.IO.FileAccess` values.</param>
  /// <param name="share">A bitwise combination of the `System.IO.FileShare` values.</param>
  /// <param name="bufferSize">The `System.IO.FileStream` buffer size.</param>
  /// <exception cref="T:System.ArgumentException">The `path` is badly formed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `path` is `null`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">No file was found and the `mode` is set to `System.IO.FileMode.Open`.</exception>
  public IsolatedStorageFileStream(string path, FileMode mode, FileAccess access, FileShare share, int bufferSize);

  /// <summary>Initializes a new instance of the `System.IO.IsolatedStorage.IsolatedStorageFileStream` class giving access to the file designated by `path`, in the specified `mode`, with the specified file `access`, using the file sharing mode specified by `share`, with the `bufferSize` specified, and in the context of the `System.IO.IsolatedStorage.IsolatedStorageFile` specified by `isf`.</summary>
  /// <param name="path">The relative path of the file within isolated storage.</param>
  /// <param name="mode">One of the `System.IO.FileMode` values.</param>
  /// <param name="access">A bitwise combination of the `System.IO.FileAccess` values.</param>
  /// <param name="share">A bitwise combination of the `System.IO.FileShare` values.</param>
  /// <param name="bufferSize">The `System.IO.FileStream` buffer size.</param>
  /// <param name="isf">The `System.IO.IsolatedStorage.IsolatedStorageFile` in which to open the `System.IO.IsolatedStorage.IsolatedStorageFileStream`.</param>
  /// <exception cref="T:System.ArgumentException">The `path` is badly formed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `path` is `null`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">No file was found and the `mode` is set to `System.IO.FileMode.Open`.</exception>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">`isf` does not have a quota.</exception>
  public IsolatedStorageFileStream(string path, FileMode mode, FileAccess access, FileShare share, int bufferSize, IsolatedStorageFile isf);

  /// <summary>Initializes a new instance of the `System.IO.IsolatedStorage.IsolatedStorageFileStream` class giving access to the file designated by `path`, in the specified `mode`, with the specified file `access`, using the file sharing mode specified by `share`, and in the context of the `System.IO.IsolatedStorage.IsolatedStorageFile` specified by `isf`.</summary>
  /// <param name="path">The relative path of the file within isolated storage.</param>
  /// <param name="mode">One of the `System.IO.FileMode` values.</param>
  /// <param name="access">A bitwise combination of the `System.IO.FileAccess` values.</param>
  /// <param name="share">A bitwise combination of the `System.IO.FileShare` values.</param>
  /// <param name="isf">The `System.IO.IsolatedStorage.IsolatedStorageFile` in which to open the `System.IO.IsolatedStorage.IsolatedStorageFileStream`.</param>
  /// <exception cref="T:System.ArgumentException">The `path` is badly formed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `path` is `null`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">No file was found and the `mode` is set to `System.IO.FileMode.Open`.</exception>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">`isf` does not have a quota.</exception>
  public IsolatedStorageFileStream(string path, FileMode mode, FileAccess access, FileShare share, IsolatedStorageFile isf);

  /// <summary>Initializes a new instance of the `System.IO.IsolatedStorage.IsolatedStorageFileStream` class giving access to the file designated by `path` in the specified `mode`, with the specified file `access`, and in the context of the `System.IO.IsolatedStorage.IsolatedStorageFile` specified by `isf`.</summary>
  /// <param name="path">The relative path of the file within isolated storage.</param>
  /// <param name="mode">One of the `System.IO.FileMode` values.</param>
  /// <param name="access">A bitwise combination of the `System.IO.FileAccess` values.</param>
  /// <param name="isf">The `System.IO.IsolatedStorage.IsolatedStorageFile` in which to open the `System.IO.IsolatedStorage.IsolatedStorageFileStream`.</param>
  /// <exception cref="T:System.ArgumentException">The `path` is badly formed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `path` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The isolated store is closed.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">No file was found and the `mode` is set to `System.IO.FileMode.Open`.</exception>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">`isf` does not have a quota.</exception>
  public IsolatedStorageFileStream(string path, FileMode mode, FileAccess access, IsolatedStorageFile isf);

  /// <summary>Initializes a new instance of the `System.IO.IsolatedStorage.IsolatedStorageFileStream` class giving access to the file designated by `path`, in the specified `mode`, and in the context of the `System.IO.IsolatedStorage.IsolatedStorageFile` specified by `isf`.</summary>
  /// <param name="path">The relative path of the file within isolated storage.</param>
  /// <param name="mode">One of the `System.IO.FileMode` values.</param>
  /// <param name="isf">The `System.IO.IsolatedStorage.IsolatedStorageFile` in which to open the `System.IO.IsolatedStorage.IsolatedStorageFileStream`.</param>
  /// <exception cref="T:System.ArgumentException">The `path` is badly formed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `path` is `null`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">No file was found and the `mode` is set to `System.IO.FileMode.Open`.</exception>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">`isf` does not have a quota.</exception>
  public IsolatedStorageFileStream(string path, FileMode mode, IsolatedStorageFile isf);

  /// <summary>Begins an asynchronous read.</summary>
  /// <param name="offset">The byte offset in `buffer` at which to begin reading.</param>
  /// <param name="numBytes">The maximum number of bytes to read.</param>
  /// <param name="userCallback">The method to call when the asynchronous read operation is completed. This parameter is optional.</param>
  /// <param name="stateObject">The status of the asynchronous read.</param>
  /// <exception cref="T:System.IO.IOException">An asynchronous read was attempted past the end of the file.</exception>
  /// <returns>An `System.IAsyncResult` object that represents the asynchronous read, which is possibly still pending. This `System.IAsyncResult` must be passed to this stream's `System.IO.IsolatedStorage.IsolatedStorageFileStream.EndRead(System.IAsyncResult)` method to determine how many bytes were read. This can be done either by the same code that called `System.IO.IsolatedStorage.IsolatedStorageFileStream.BeginRead(System.Byte[],System.Int32,System.Int32,System.AsyncCallback,System.Object)` or in a callback passed to `System.IO.IsolatedStorage.IsolatedStorageFileStream.BeginRead(System.Byte[],System.Int32,System.Int32,System.AsyncCallback,System.Object)`.</returns>
  public IAsyncResult BeginRead(byte[] array, int offset, int numBytes, AsyncCallback userCallback, object stateObject);

  /// <summary>Begins an asynchronous write.</summary>
  /// <param name="offset">The byte offset in `buffer` at which to begin writing.</param>
  /// <param name="numBytes">The maximum number of bytes to write.</param>
  /// <param name="userCallback">The method to call when the asynchronous write operation is completed. This parameter is optional.</param>
  /// <param name="stateObject">The status of the asynchronous write.</param>
  /// <exception cref="T:System.IO.IOException">An asynchronous write was attempted past the end of the file.</exception>
  /// <returns>An `System.IAsyncResult` that represents the asynchronous write, which is possibly still pending. This `System.IAsyncResult` must be passed to this stream's `System.IO.Stream.EndWrite(System.IAsyncResult)` method to ensure that the write is complete, then frees resources appropriately. This can be done either by the same code that called `System.IO.Stream.BeginWrite(System.Byte[],System.Int32,System.Int32,System.AsyncCallback,System.Object)` or in a callback passed to `System.IO.Stream.BeginWrite(System.Byte[],System.Int32,System.Int32,System.AsyncCallback,System.Object)`.</returns>
  public IAsyncResult BeginWrite(byte[] array, int offset, int numBytes, AsyncCallback userCallback, object stateObject);

  /// <summary>Asynchronously releases the unmanaged resources used by the `System.IO.IsolatedStorage.IsolatedStorageFileStream`.</summary>
  /// <returns>A task that represents the asynchronous dispose operation.</returns>
  public ValueTask DisposeAsync();

  /// <summary>Ends a pending asynchronous read request.</summary>
  /// <param name="asyncResult">The pending asynchronous request.</param>
  /// <exception cref="T:System.ArgumentNullException">The `asyncResult` is `null`.</exception>
  /// <returns>The number of bytes read from the stream, between zero and the number of requested bytes. Streams will only return zero at the end of the stream. Otherwise, they will block until at least one byte is available.</returns>
  public int EndRead(IAsyncResult asyncResult);

  /// <summary>Ends an asynchronous write.</summary>
  /// <param name="asyncResult">The pending asynchronous I/O request to end.</param>
  /// <exception cref="T:System.ArgumentNullException">The `asyncResult` parameter is `null`.</exception>
  public void EndWrite(IAsyncResult asyncResult);

  /// <summary>Clears buffers for this stream and causes any buffered data to be written to the file.</summary>
  public void Flush();

  /// <summary>Clears buffers for this stream and causes any buffered data to be written to the file, and also clears all intermediate file buffers.</summary>
  /// <param name="flushToDisk">`true` to flush all intermediate file buffers; otherwise, `false`.</param>
  public void Flush(bool flushToDisk);

  /// <summary>Asynchronously clears buffers for this stream and causes any buffered data to be written to the file.</summary>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous flush operation.</returns>
  public Task FlushAsync(CancellationToken cancellationToken);

  /// <summary>Prevents other processes from reading from or writing to the stream.</summary>
  /// <param name="position">The starting position of the range to lock. The value of this parameter must be equal to or greater than 0 (zero).</param>
  /// <param name="length">The number of bytes to lock.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`position` or `length` is negative.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The file is closed.</exception>
  /// <exception cref="T:System.IO.IOException">The process cannot access the file because another process has locked a portion of the file.</exception>
  public void Lock(long position, long length);

  /// <summary>Copies bytes from the current buffered `System.IO.IsolatedStorage.IsolatedStorageFileStream` object to a byte array.</summary>
  /// <param name="buffer">The buffer to write the data into.</param>
  /// <param name="offset">The offset in the buffer at which to begin writing.</param>
  /// <param name="count">The maximum number of bytes to read.</param>
  /// <returns>The total number of bytes read into the `buffer`. This can be less than the number of bytes requested if that many bytes are not currently available, or zero if the end of the stream is reached.</returns>
  public int Read(byte[] buffer, int offset, int count);

  /// <summary>Copies bytes from the current buffered `System.IO.IsolatedStorage.IsolatedStorageFileStream` object to a byte span.</summary>
  /// <param name="buffer">The buffer to write the data into.</param>
  /// <returns>The total number of bytes read into the `buffer`. This can be less than the number of bytes requested if that many bytes are not currently available, or zero if the end of the stream is reached.</returns>
  public int Read(Span<byte> buffer);

  /// <summary>Asynchronously copies bytes from the current buffered `System.IO.IsolatedStorage.IsolatedStorageFileStream` object to a byte array.</summary>
  /// <param name="buffer">The buffer to write the data into.</param>
  /// <param name="offset">The offset in the buffer at which to begin writing.</param>
  /// <param name="count">The maximum number of bytes to read.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous read operation. It wraps the total number of bytes read into the `buffer`. This can be less than the number of bytes requested if that many bytes are not currently available, or zero if the end of the stream is reached.</returns>
  public Task<int> ReadAsync(byte[] buffer, int offset, int count, CancellationToken cancellationToken);

  /// <summary>Asynchronously copies bytes from the current buffered `System.IO.IsolatedStorage.IsolatedStorageFileStream` object to a byte memory range.</summary>
  /// <param name="buffer">The buffer to write the data into.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous read operation. It wraps the total number of bytes read into the `buffer`. This can be less than the number of bytes requested if that many bytes are not currently available, or zero if the end of the stream is reached.</returns>
  public ValueTask<int> ReadAsync(Memory<byte> buffer, CancellationToken cancellationToken = default);

  /// <summary>Reads a single byte from the `System.IO.IsolatedStorage.IsolatedStorageFileStream` object in isolated storage.</summary>
  /// <returns>The 8-bit unsigned integer value read from the isolated storage file.</returns>
  public int ReadByte();

  /// <summary>Sets the current position of this `System.IO.IsolatedStorage.IsolatedStorageFileStream` object to the specified value.</summary>
  /// <param name="offset">The new position of the `System.IO.IsolatedStorage.IsolatedStorageFileStream` object.</param>
  /// <param name="origin">One of the `System.IO.SeekOrigin` values.</param>
  /// <exception cref="T:System.ArgumentException">The `origin` must be one of the `System.IO.SeekOrigin` values.</exception>
  /// <returns>The new position in the `System.IO.IsolatedStorage.IsolatedStorageFileStream` object.</returns>
  public long Seek(long offset, SeekOrigin origin);

  /// <summary>Sets the length of this `System.IO.IsolatedStorage.IsolatedStorageFileStream` object to the specified `value`.</summary>
  /// <param name="value">The new length of the `System.IO.IsolatedStorage.IsolatedStorageFileStream` object.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`value` is a negative number.</exception>
  public void SetLength(long value);

  /// <summary>Allows other processes to access all or part of a file that was previously locked.</summary>
  /// <param name="position">The starting position of the range to unlock. The value of this parameter must be equal to or greater than 0 (zero).</param>
  /// <param name="length">The number of bytes to unlock.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`position` or `length` is negative.</exception>
  public void Unlock(long position, long length);

  /// <summary>Writes a block of bytes to the isolated storage file stream object using data read from a buffer consisting of a byte array.</summary>
  /// <param name="buffer">The byte array from which to copy bytes to the current isolated storage file stream.</param>
  /// <param name="offset">The byte offset in `buffer` from which to begin.</param>
  /// <param name="count">The maximum number of bytes to write.</param>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">The write attempt exceeds the quota for the `System.IO.IsolatedStorage.IsolatedStorageFileStream` object.</exception>
  public void Write(byte[] buffer, int offset, int count);

  /// <summary>Writes a block of bytes to the isolated storage file stream object using data read from a buffer consisting of a read-only byte span.</summary>
  /// <param name="buffer">The read-only byte span from which to copy bytes to the current isolated storage file stream.</param>
  public void Write(ReadOnlySpan<byte> buffer);

  /// <summary>Asynchronously writes a block of bytes to the isolated storage file stream object using data read from a buffer consisting of a byte array.</summary>
  /// <param name="buffer">The byte array from which to copy bytes to the current isolated storage file stream.</param>
  /// <param name="offset">The byte offset in `buffer` from which to begin.</param>
  /// <param name="count">The maximum number of bytes to write.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteAsync(byte[] buffer, int offset, int count, CancellationToken cancellationToken);

  /// <summary>Asynchronously writes a block of bytes to the isolated storage file stream object using data read from a buffer consisting of a read-only byte memory range.</summary>
  /// <param name="buffer">The read-only byte memory from which to copy bytes to the current isolated storage file stream.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public ValueTask WriteAsync(ReadOnlyMemory<byte> buffer, CancellationToken cancellationToken = default);

  /// <summary>Writes a single byte to the `System.IO.IsolatedStorage.IsolatedStorageFileStream` object.</summary>
  /// <param name="value">The byte value to write to the isolated storage file.</param>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">The write attempt exceeds the quota for the `System.IO.IsolatedStorage.IsolatedStorageFileStream` object.</exception>
  public void WriteByte(byte value);
}
