using System.IO;

/// <summary>Adds a buffering layer to read and write operations on another stream. This class cannot be inherited.</summary>
public class BufferedStream : Stream {

  /// <summary>Gets the buffer size in bytes for this buffered stream.</summary>
  /// <returns>An integer representing the buffer size in bytes.</returns>
  public int BufferSize { get; }

  /// <summary>Gets a value indicating whether the current stream supports reading.</summary>
  /// <returns>`true` if the stream supports reading; `false` if the stream is closed or was opened with write-only access.</returns>
  public bool CanRead { get; }

  /// <summary>Gets a value indicating whether the current stream supports seeking.</summary>
  /// <returns>`true` if the stream supports seeking; `false` if the stream is closed or if the stream was constructed from an operating system handle such as a pipe or output to the console.</returns>
  public bool CanSeek { get; }

  /// <summary>Gets a value indicating whether the current stream supports writing.</summary>
  /// <returns>`true` if the stream supports writing; `false` if the stream is closed or was opened with read-only access.</returns>
  public bool CanWrite { get; }

  /// <summary>Gets the stream length in bytes.</summary>
  /// <exception cref="T:System.IO.IOException">The underlying stream is `null` or closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The stream does not support seeking.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Methods were called after the stream was closed.</exception>
  /// <returns>The stream length in bytes.</returns>
  public long Length { get; }

  /// <summary>Gets the position within the current stream.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value passed to `System.IO.BufferedStream.Seek(System.Int64,System.IO.SeekOrigin)` is negative.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs, such as the stream being closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The stream does not support seeking.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Methods were called after the stream was closed.</exception>
  /// <returns>The position within the current stream.</returns>
  public long Position { get; set; }

  /// <summary>Gets the underlying `System.IO.Stream` instance for this buffered stream.</summary>
  /// <returns>The underlying stream instance.</returns>
  public Stream UnderlyingStream { get; }

  /// <summary>Initializes a new instance of the `System.IO.BufferedStream` class with a default buffer size of 4096 bytes.</summary>
  /// <param name="stream">The current stream.</param>
  /// <exception cref="T:System.ArgumentNullException">`stream` is `null`.</exception>
  public BufferedStream(Stream stream);

  /// <summary>Initializes a new instance of the `System.IO.BufferedStream` class with the specified buffer size.</summary>
  /// <param name="stream">The current stream.</param>
  /// <param name="bufferSize">The buffer size in bytes.</param>
  /// <exception cref="T:System.ArgumentNullException">`stream` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`bufferSize` is negative.</exception>
  public BufferedStream(Stream stream, int bufferSize);

  /// <summary>Begins an asynchronous read operation. (Consider using `System.IO.BufferedStream.ReadAsync(System.Byte[],System.Int32,System.Int32,System.Threading.CancellationToken)` instead.)</summary>
  /// <param name="buffer">The buffer to read the data into.</param>
  /// <param name="offset">The byte offset in `buffer` at which to begin writing data read from the stream.</param>
  /// <param name="count">The maximum number of bytes to read.</param>
  /// <param name="callback">An optional asynchronous callback, to be called when the read is complete.</param>
  /// <param name="state">A user-provided object that distinguishes this particular asynchronous read request from other requests.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `count` is negative.</exception>
  /// <exception cref="T:System.IO.IOException">Attempted an asynchronous read past the end of the stream.</exception>
  /// <exception cref="T:System.ArgumentException">The buffer length minus `offset` is less than `count`.</exception>
  /// <exception cref="T:System.NotSupportedException">The current stream does not support the read operation.</exception>
  /// <returns>An object that represents the asynchronous read, which could still be pending.</returns>
  public IAsyncResult BeginRead(byte[] buffer, int offset, int count, AsyncCallback callback, object state);

  /// <summary>Begins an asynchronous write operation. (Consider using `System.IO.BufferedStream.WriteAsync(System.Byte[],System.Int32,System.Int32,System.Threading.CancellationToken)` instead.)</summary>
  /// <param name="buffer">The buffer containing data to write to the current stream.</param>
  /// <param name="offset">The zero-based byte offset in `buffer` at which to begin copying bytes to the current stream.</param>
  /// <param name="count">The maximum number of bytes to write.</param>
  /// <param name="callback">The method to be called when the asynchronous write operation is completed.</param>
  /// <param name="state">A user-provided object that distinguishes this particular asynchronous write request from other requests.</param>
  /// <exception cref="T:System.ArgumentException">`buffer` length minus `offset` is less than `count`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `count` is negative.</exception>
  /// <exception cref="T:System.NotSupportedException">The stream does not support writing.</exception>
  /// <returns>An object that references the asynchronous write, which could still be pending.</returns>
  public IAsyncResult BeginWrite(byte[] buffer, int offset, int count, AsyncCallback callback, object state);

  /// <summary>Reads the bytes from the current buffered stream and writes them to another stream.</summary>
  /// <param name="destination">The stream to which the contents of the current buffered stream will be copied.</param>
  /// <param name="bufferSize">The size of the buffer. This value must be greater than zero. The default size is 81920.</param>
  /// <exception cref="T:System.ArgumentNullException">`destination` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`bufferSize` is negative or zero.</exception>
  /// <exception cref="T:System.NotSupportedException">The current stream does not support reading. -or- `destination` does not support writing.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Either the current stream or `destination` was closed before the `System.IO.Stream.CopyTo(System.IO.Stream)` method was called.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  public void CopyTo(Stream destination, int bufferSize);

  /// <summary>Asynchronously reads the bytes from the current buffered stream and writes them to another stream, using a specified buffer size and cancellation token.</summary>
  /// <param name="destination">The stream to which the contents of the current buffered stream will be copied.</param>
  /// <param name="bufferSize">The size, in bytes, of the buffer. This value must be greater than zero. The default sizer is 81920.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous copy operation.</returns>
  public Task CopyToAsync(Stream destination, int bufferSize, CancellationToken cancellationToken);

  /// <summary>Asynchronously releases the unmanaged resources used by the buffered stream.</summary>
  /// <returns>A task that represents the asynchronous dispose operation.</returns>
  public ValueTask DisposeAsync();

  /// <summary>Waits for the pending asynchronous read operation to complete. (Consider using `System.IO.BufferedStream.ReadAsync(System.Byte[],System.Int32,System.Int32,System.Threading.CancellationToken)` instead.)</summary>
  /// <param name="asyncResult">The reference to the pending asynchronous request to wait for.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">This `System.IAsyncResult` object was not created by calling `System.IO.BufferedStream.BeginRead(System.Byte[],System.Int32,System.Int32,System.AsyncCallback,System.Object)` on this class.</exception>
  /// <returns>The number of bytes read from the stream, between 0 (zero) and the number of bytes you requested. Streams only return 0 only at the end of the stream, otherwise, they should block until at least 1 byte is available.</returns>
  public int EndRead(IAsyncResult asyncResult);

  /// <summary>Ends an asynchronous write operation and blocks until the I/O operation is complete. (Consider using `System.IO.BufferedStream.WriteAsync(System.Byte[],System.Int32,System.Int32,System.Threading.CancellationToken)` instead.)</summary>
  /// <param name="asyncResult">The pending asynchronous request.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">This `System.IAsyncResult` object was not created by calling `System.IO.BufferedStream.BeginWrite(System.Byte[],System.Int32,System.Int32,System.AsyncCallback,System.Object)` on this class.</exception>
  public void EndWrite(IAsyncResult asyncResult);

  /// <summary>Clears all buffers for this stream and causes any buffered data to be written to the underlying device.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The stream has been disposed.</exception>
  /// <exception cref="T:System.IO.IOException">The data source or repository is not open.</exception>
  public void Flush();

  /// <summary>Asynchronously clears all buffers for this stream, causes any buffered data to be written to the underlying device, and monitors cancellation requests.</summary>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ObjectDisposedException">The stream has been disposed.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous flush operation.</returns>
  public Task FlushAsync(CancellationToken cancellationToken);

  /// <summary>Copies bytes from the current buffered stream to an array.</summary>
  /// <param name="offset">The byte offset in the buffer at which to begin reading bytes.</param>
  /// <param name="count">The number of bytes to be read.</param>
  /// <exception cref="T:System.ArgumentException">Length of `array` minus `offset` is less than `count`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `count` is negative.</exception>
  /// <exception cref="T:System.IO.IOException">The stream is not open or is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The stream does not support reading.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Methods were called after the stream was closed.</exception>
  /// <returns>The total number of bytes read into `array`. This can be less than the number of bytes requested if that many bytes are not currently available, or 0 if the end of the stream has been reached before any data can be read.</returns>
  public int Read(byte[] buffer, int offset, int count);

  /// <summary>Copies bytes from the current buffered stream to a byte span and advances the position within the buffered stream by the number of bytes read.</summary>
  /// <param name="destination">A region of memory. When this method returns, the contents of this region are replaced by the bytes read from the current source.</param>
  /// <returns>The total number of bytes read into the buffer. This can be less than the number of bytes allocated in the buffer if that many bytes are not currently available, or zero (0) if the end of the stream has been reached.</returns>
  public int Read(Span<byte> destination);

  /// <summary>Asynchronously reads a sequence of bytes from the current stream, advances the position within the stream by the number of bytes read, and monitors cancellation requests.</summary>
  /// <param name="buffer">The buffer to write the data into.</param>
  /// <param name="offset">The byte offset in `buffer` at which to begin writing data from the stream.</param>
  /// <param name="count">The maximum number of bytes to read.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `count` is negative.</exception>
  /// <exception cref="T:System.ArgumentException">The sum of `offset` and `count` is larger than the buffer length.</exception>
  /// <exception cref="T:System.NotSupportedException">The stream does not support reading.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream has been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The stream is currently in use by a previous read operation.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous read operation. The returned task contains the total number of bytes read into the buffer. The result value can be less than the number of bytes requested if the number of bytes currently available is less than the requested number, or it can be 0 (zero) if the end of the stream has been reached.</returns>
  public Task<int> ReadAsync(byte[] buffer, int offset, int count, CancellationToken cancellationToken);

  /// <summary>Asynchronously reads a sequence of bytes from the current buffered stream and advances the position within the buffered stream by the number of bytes read.</summary>
  /// <param name="buffer">The region of memory to write the data into.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous read operation. The value of its `System.Threading.Tasks.ValueTask.Result` property contains the total number of bytes read into the buffer. The result value can be less than the number of bytes allocated in the buffer if that many bytes are not currently available, or it can be 0 (zero) if the end of the stream has been reached.</returns>
  public ValueTask<int> ReadAsync(Memory<byte> buffer, CancellationToken cancellationToken = default);

  /// <summary>Reads a byte from the underlying stream and returns the byte cast to an `int`, or returns -1 if reading from the end of the stream.</summary>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs, such as the stream being closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The stream does not support reading.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Methods were called after the stream was closed.</exception>
  /// <returns>The byte cast to an `int`, or -1 if reading from the end of the stream.</returns>
  public int ReadByte();

  /// <summary>Sets the position within the current buffered stream.</summary>
  /// <param name="offset">A byte offset relative to `origin`.</param>
  /// <param name="origin">A value of type `System.IO.SeekOrigin` indicating the reference point from which to obtain the new position.</param>
  /// <exception cref="T:System.IO.IOException">The stream is not open or is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The stream does not support seeking.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Methods were called after the stream was closed.</exception>
  /// <returns>The new position within the current buffered stream.</returns>
  public long Seek(long offset, SeekOrigin origin);

  /// <summary>Sets the length of the buffered stream.</summary>
  /// <param name="value">An integer indicating the desired length of the current buffered stream in bytes.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`value` is negative.</exception>
  /// <exception cref="T:System.IO.IOException">The stream is not open or is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The stream does not support both writing and seeking.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Methods were called after the stream was closed.</exception>
  public void SetLength(long value);

  /// <summary>Copies bytes to the buffered stream and advances the current position within the buffered stream by the number of bytes written.</summary>
  /// <param name="offset">The offset in the buffer at which to begin copying bytes to the current buffered stream.</param>
  /// <param name="count">The number of bytes to be written to the current buffered stream.</param>
  /// <exception cref="T:System.ArgumentException">Length of `array` minus `offset` is less than `count`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `count` is negative.</exception>
  /// <exception cref="T:System.IO.IOException">The stream is closed or `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The stream does not support writing.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Methods were called after the stream was closed.</exception>
  public void Write(byte[] buffer, int offset, int count);

  /// <summary>Writes a sequence of bytes to the current buffered stream and advances the current position within this buffered stream by the number of bytes written.</summary>
  /// <param name="buffer">A region of memory. This method copies the contents of this region to the current buffered stream.</param>
  public void Write(ReadOnlySpan<byte> buffer);

  /// <summary>Asynchronously writes a sequence of bytes to the current stream, advances the current position within this stream by the number of bytes written, and monitors cancellation requests.</summary>
  /// <param name="buffer">The buffer to write data from.</param>
  /// <param name="offset">The zero-based byte offset in `buffer` from which to begin copying bytes to the stream.</param>
  /// <param name="count">The maximum number of bytes to write.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `count` is negative.</exception>
  /// <exception cref="T:System.ArgumentException">The sum of `offset` and `count` is larger than the buffer length.</exception>
  /// <exception cref="T:System.NotSupportedException">The stream does not support writing.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream has been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The stream is currently in use by a previous write operation.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteAsync(byte[] buffer, int offset, int count, CancellationToken cancellationToken);

  /// <summary>Asynchronously writes a sequence of bytes to the current buffered stream, advances the current position within this buffered stream by the number of bytes written, and monitors cancellation requests.</summary>
  /// <param name="buffer">The region of memory to write data from.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public ValueTask WriteAsync(ReadOnlyMemory<byte> buffer, CancellationToken cancellationToken = default);

  /// <summary>Writes a byte to the current position in the buffered stream.</summary>
  /// <param name="value">A byte to write to the stream.</param>
  /// <exception cref="T:System.NotSupportedException">The stream does not support writing.</exception>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Methods were called after the stream was closed.</exception>
  public void WriteByte(byte value);
}
