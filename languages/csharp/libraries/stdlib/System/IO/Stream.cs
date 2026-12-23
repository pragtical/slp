using System.IO;

/// <summary>Provides a generic view of a sequence of bytes. This is an abstract class.</summary>
public class Stream : MarshalByRefObject {

  /// <summary>A `Stream` with no backing store.</summary>
  public static Stream Null;

  /// <summary>When overridden in a derived class, gets a value indicating whether the current stream supports reading.</summary>
  /// <returns>`true` if the stream supports reading; otherwise, `false`.</returns>
  public bool CanRead { get; }

  /// <summary>When overridden in a derived class, gets a value indicating whether the current stream supports seeking.</summary>
  /// <returns>`true` if the stream supports seeking; otherwise, `false`.</returns>
  public bool CanSeek { get; }

  /// <summary>Gets a value that determines whether the current stream can time out.</summary>
  /// <returns>A value that determines whether the current stream can time out.</returns>
  public bool CanTimeout { get; }

  /// <summary>When overridden in a derived class, gets a value indicating whether the current stream supports writing.</summary>
  /// <returns>`true` if the stream supports writing; otherwise, `false`.</returns>
  public bool CanWrite { get; }

  /// <summary>When overridden in a derived class, gets the length in bytes of the stream.</summary>
  /// <exception cref="T:System.NotSupportedException">A class derived from `Stream` does not support seeking and the length is unknown.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Methods were called after the stream was closed.</exception>
  /// <returns>A long value representing the length of the stream in bytes.</returns>
  public long Length { get; }

  /// <summary>When overridden in a derived class, gets or sets the position within the current stream.</summary>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <exception cref="T:System.NotSupportedException">The stream does not support seeking.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Methods were called after the stream was closed.</exception>
  /// <returns>The current position within the stream.</returns>
  public long Position { get; set; }

  /// <summary>Gets or sets a value, in milliseconds, that determines how long the stream will attempt to read before timing out.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.IO.Stream.ReadTimeout` method always throws an `System.InvalidOperationException`.</exception>
  /// <returns>A value, in milliseconds, that determines how long the stream will attempt to read before timing out.</returns>
  public int ReadTimeout { get; set; }

  /// <summary>Gets or sets a value, in milliseconds, that determines how long the stream will attempt to write before timing out.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.IO.Stream.WriteTimeout` method always throws an `System.InvalidOperationException`.</exception>
  /// <returns>A value, in milliseconds, that determines how long the stream will attempt to write before timing out.</returns>
  public int WriteTimeout { get; set; }

  /// <summary>Begins an asynchronous read operation. (Consider using `System.IO.Stream.ReadAsync(System.Byte[],System.Int32,System.Int32)` instead.)</summary>
  /// <param name="buffer">The buffer to read the data into.</param>
  /// <param name="offset">The byte offset in `buffer` at which to begin writing data read from the stream.</param>
  /// <param name="count">The maximum number of bytes to read.</param>
  /// <param name="callback">An optional asynchronous callback, to be called when the read is complete.</param>
  /// <param name="state">A user-provided object that distinguishes this particular asynchronous read request from other requests.</param>
  /// <exception cref="T:System.IO.IOException">Attempted an asynchronous read past the end of the stream, or a disk error occurs.</exception>
  /// <exception cref="T:System.ArgumentException">One or more of the arguments is invalid.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Methods were called after the stream was closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The current `Stream` implementation does not support the read operation.</exception>
  /// <returns>An `System.IAsyncResult` that represents the asynchronous read, which could still be pending.</returns>
  public IAsyncResult BeginRead(byte[] buffer, int offset, int count, AsyncCallback callback, object state);

  /// <summary>Begins an asynchronous write operation. (Consider using `System.IO.Stream.WriteAsync(System.Byte[],System.Int32,System.Int32)` instead.)</summary>
  /// <param name="buffer">The buffer to write data from.</param>
  /// <param name="offset">The byte offset in `buffer` from which to begin writing.</param>
  /// <param name="count">The maximum number of bytes to write.</param>
  /// <param name="callback">An optional asynchronous callback, to be called when the write is complete.</param>
  /// <param name="state">A user-provided object that distinguishes this particular asynchronous write request from other requests.</param>
  /// <exception cref="T:System.IO.IOException">Attempted an asynchronous write past the end of the stream, or a disk error occurs.</exception>
  /// <exception cref="T:System.ArgumentException">One or more of the arguments is invalid.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Methods were called after the stream was closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The current `Stream` implementation does not support the write operation.</exception>
  /// <returns>An `IAsyncResult` that represents the asynchronous write, which could still be pending.</returns>
  public IAsyncResult BeginWrite(byte[] buffer, int offset, int count, AsyncCallback callback, object state);

  /// <summary>Closes the current stream and releases any resources (such as sockets and file handles) associated with the current stream. Instead of calling this method, ensure that the stream is properly disposed.</summary>
  public void Close();

  /// <summary>Reads the bytes from the current stream and writes them to another stream. Both streams positions are advanced by the number of bytes copied.</summary>
  /// <param name="destination">The stream to which the contents of the current stream will be copied.</param>
  /// <exception cref="T:System.ArgumentNullException">`destination` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The current stream does not support reading. -or- `destination` does not support writing.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Either the current stream or `destination` were closed before the `System.IO.Stream.CopyTo(System.IO.Stream)` method was called.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  public void CopyTo(Stream destination);

  /// <summary>Reads the bytes from the current stream and writes them to another stream, using a specified buffer size. Both streams positions are advanced by the number of bytes copied.</summary>
  /// <param name="destination">The stream to which the contents of the current stream will be copied.</param>
  /// <param name="bufferSize">The size of the buffer. This value must be greater than zero. The default size is 81920.</param>
  /// <exception cref="T:System.ArgumentNullException">`destination` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`bufferSize` is negative or zero.</exception>
  /// <exception cref="T:System.NotSupportedException">The current stream does not support reading. -or- `destination` does not support writing.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Either the current stream or `destination` were closed before the `System.IO.Stream.CopyTo(System.IO.Stream)` method was called.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  public void CopyTo(Stream destination, int bufferSize);

  /// <summary>Asynchronously reads the bytes from the current stream and writes them to another stream. Both streams positions are advanced by the number of bytes copied.</summary>
  /// <param name="destination">The stream to which the contents of the current stream will be copied.</param>
  /// <exception cref="T:System.ArgumentNullException">`destination` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Either the current stream or the destination stream is disposed.</exception>
  /// <exception cref="T:System.NotSupportedException">The current stream does not support reading, or the destination stream does not support writing.</exception>
  /// <returns>A task that represents the asynchronous copy operation.</returns>
  public Task CopyToAsync(Stream destination);

  /// <summary>Asynchronously reads the bytes from the current stream and writes them to another stream, using a specified buffer size. Both streams positions are advanced by the number of bytes copied.</summary>
  /// <param name="destination">The stream to which the contents of the current stream will be copied.</param>
  /// <param name="bufferSize">The size, in bytes, of the buffer. This value must be greater than zero. The default size is 81920.</param>
  /// <exception cref="T:System.ArgumentNullException">`destination` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`bufferSize` is negative or zero.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Either the current stream or the destination stream is disposed.</exception>
  /// <exception cref="T:System.NotSupportedException">The current stream does not support reading, or the destination stream does not support writing.</exception>
  /// <returns>A task that represents the asynchronous copy operation.</returns>
  public Task CopyToAsync(Stream destination, int bufferSize);

  /// <summary>Asynchronously reads the bytes from the current stream and writes them to another stream, using a specified buffer size and cancellation token. Both streams positions are advanced by the number of bytes copied.</summary>
  /// <param name="destination">The stream to which the contents of the current stream will be copied.</param>
  /// <param name="bufferSize">The size, in bytes, of the buffer. This value must be greater than zero. The default size is 81920.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`destination` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`bufferSize` is negative or zero.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Either the current stream or the destination stream is disposed.</exception>
  /// <exception cref="T:System.NotSupportedException">The current stream does not support reading, or the destination stream does not support writing.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous copy operation.</returns>
  public Task CopyToAsync(Stream destination, int bufferSize, CancellationToken cancellationToken);

  /// <summary>Asynchronously reads the bytes from the current stream and writes them to another stream, using a specified cancellation token. Both streams positions are advanced by the number of bytes copied.</summary>
  /// <param name="destination">The stream to which the contents of the current stream will be copied.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous copy operation.</returns>
  public Task CopyToAsync(Stream destination, CancellationToken cancellationToken);

  /// <summary>Releases all resources used by the `System.IO.Stream`.</summary>
  public void Dispose();

  /// <summary>Asynchronously releases the unmanaged resources used by the `System.IO.Stream`.</summary>
  /// <returns>A task that represents the asynchronous dispose operation.</returns>
  public ValueTask DisposeAsync();

  /// <summary>Waits for the pending asynchronous read to complete. (Consider using `System.IO.Stream.ReadAsync(System.Byte[],System.Int32,System.Int32)` instead.)</summary>
  /// <param name="asyncResult">The reference to the pending asynchronous request to finish.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">A handle to the pending read operation is not available. -or- The pending operation does not support reading.</exception>
  /// <exception cref="T:System.InvalidOperationException">`asyncResult` did not originate from a `System.IO.Stream.BeginRead(System.Byte[],System.Int32,System.Int32,System.AsyncCallback,System.Object)` method on the current stream.</exception>
  /// <exception cref="T:System.IO.IOException">The stream is closed or an internal error has occurred.</exception>
  /// <returns>The number of bytes read from the stream, between zero (0) and the number of bytes requested. ReadAsync returns zero (0) only if zero bytes were requested or if no more bytes will be available because it's at the end of the stream; otherwise, read operations do not complete until at least one byte is available. If zero bytes are requested, read operations may complete immediately or may not complete until at least one byte is available (but without consuming any data).</returns>
  public int EndRead(IAsyncResult asyncResult);

  /// <summary>Ends an asynchronous write operation. (Consider using `System.IO.Stream.WriteAsync(System.Byte[],System.Int32,System.Int32)` instead.)</summary>
  /// <param name="asyncResult">A reference to the outstanding asynchronous I/O request.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">A handle to the pending write operation is not available. -or- The pending operation does not support writing.</exception>
  /// <exception cref="T:System.InvalidOperationException">`asyncResult` did not originate from a `System.IO.Stream.BeginWrite(System.Byte[],System.Int32,System.Int32,System.AsyncCallback,System.Object)` method on the current stream.</exception>
  /// <exception cref="T:System.IO.IOException">The stream is closed or an internal error has occurred.</exception>
  public void EndWrite(IAsyncResult asyncResult);

  /// <summary>When overridden in a derived class, clears all buffers for this stream and causes any buffered data to be written to the underlying device.</summary>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  public void Flush();

  /// <summary>Asynchronously clears all buffers for this stream and causes any buffered data to be written to the underlying device.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The stream has been disposed.</exception>
  /// <returns>A task that represents the asynchronous flush operation.</returns>
  public Task FlushAsync();

  /// <summary>Asynchronously clears all buffers for this stream, causes any buffered data to be written to the underlying device, and monitors cancellation requests.</summary>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ObjectDisposedException">The stream has been disposed.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous flush operation.</returns>
  public Task FlushAsync(CancellationToken cancellationToken);

  /// <summary>When overridden in a derived class, reads a sequence of bytes from the current stream and advances the position within the stream by the number of bytes read.</summary>
  /// <param name="buffer">An array of bytes. When this method returns, the buffer contains the specified byte array with the values between `offset` and (`offset` + `count` - 1) replaced by the bytes read from the current source.</param>
  /// <param name="offset">The zero-based byte offset in `buffer` at which to begin storing the data read from the current stream.</param>
  /// <param name="count">The maximum number of bytes to be read from the current stream.</param>
  /// <exception cref="T:System.ArgumentException">The sum of `offset` and `count` is larger than the buffer length.</exception>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `count` is negative.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <exception cref="T:System.NotSupportedException">The stream does not support reading.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Methods were called after the stream was closed.</exception>
  /// <returns>The total number of bytes read into the buffer. This can be less than the number of bytes requested if that many bytes are not currently available, or zero (0) if `count` is 0 or the end of the stream has been reached.</returns>
  public int Read(byte[] buffer, int offset, int count);

  /// <summary>When overridden in a derived class, reads a sequence of bytes from the current stream and advances the position within the stream by the number of bytes read.</summary>
  /// <param name="buffer">A region of memory. When this method returns, the contents of this region are replaced by the bytes read from the current source.</param>
  /// <returns>The total number of bytes read into the buffer. This can be less than the size of the buffer if that many bytes are not currently available, or zero (0) if the buffer's length is zero or the end of the stream has been reached.</returns>
  public int Read(Span<byte> buffer);

  /// <summary>Asynchronously reads a sequence of bytes from the current stream and advances the position within the stream by the number of bytes read.</summary>
  /// <param name="buffer">The buffer to write the data into.</param>
  /// <param name="offset">The byte offset in `buffer` at which to begin writing data from the stream.</param>
  /// <param name="count">The maximum number of bytes to read.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `count` is negative.</exception>
  /// <exception cref="T:System.ArgumentException">The sum of `offset` and `count` is larger than the buffer length.</exception>
  /// <exception cref="T:System.NotSupportedException">The stream does not support reading.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream has been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The stream is currently in use by a previous read operation.</exception>
  /// <returns>A task that represents the asynchronous read operation. The value of the `TResult` parameter contains the total number of bytes read into the buffer. The result value can be less than the number of bytes requested if the number of bytes currently available is less than the requested number, or it can be 0 (zero) if `count` is 0 or if the end of the stream has been reached.</returns>
  public Task<int> ReadAsync(byte[] buffer, int offset, int count);

  /// <summary>Asynchronously reads a sequence of bytes from the current stream, advances the position within the stream by the number of bytes read, and monitors cancellation requests.</summary>
  /// <param name="buffer">The buffer to write the data into.</param>
  /// <param name="offset">The byte offset in `buffer` at which to begin writing data from the stream.</param>
  /// <param name="count">The maximum number of bytes to read.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `count` is negative.</exception>
  /// <exception cref="T:System.ArgumentException">The sum of `offset` and `count` is larger than the buffer length.</exception>
  /// <exception cref="T:System.NotSupportedException">The stream does not support reading.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream has been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The stream is currently in use by a previous read operation.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous read operation. The value of the `TResult` parameter contains the total number of bytes read into the buffer. The result value can be less than the number of bytes requested if the number of bytes currently available is less than the requested number, or it can be 0 (zero) if `count` is 0 or if the end of the stream has been reached.</returns>
  public Task<int> ReadAsync(byte[] buffer, int offset, int count, CancellationToken cancellationToken);

  /// <summary>Asynchronously reads a sequence of bytes from the current stream, advances the position within the stream by the number of bytes read, and monitors cancellation requests.</summary>
  /// <param name="buffer">The region of memory to write the data into.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous read operation. The value of its `System.Threading.Tasks.ValueTask.Result` property contains the total number of bytes read into the buffer. The result value can be less than the length of the buffer if that many bytes are not currently available, or it can be 0 (zero) if the length of the buffer is 0 or if the end of the stream has been reached.</returns>
  public ValueTask<int> ReadAsync(Memory<byte> buffer, CancellationToken cancellationToken = default);

  /// <summary>Reads at least a minimum number of bytes from the current stream and advances the position within the stream by the number of bytes read.</summary>
  /// <param name="buffer">A region of memory. When this method returns, the contents of this region are replaced by the bytes read from the current stream.</param>
  /// <param name="minimumBytes">The minimum number of bytes to read into the buffer.</param>
  /// <param name="throwOnEndOfStream">`true` to throw an exception if the end of the stream is reached before reading `minimumBytes` of bytes; `false` to return less than `minimumBytes` when the end of the stream is reached. The default is `true`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`minimumBytes` is negative, or is greater than the length of `buffer`.</exception>
  /// <exception cref="T:System.IO.EndOfStreamException">`throwOnEndOfStream` is `true` and the end of the stream is reached before reading `minimumBytes` bytes of data.</exception>
  /// <returns>The total number of bytes read into the buffer. This is guaranteed to be greater than or equal to `minimumBytes` when `throwOnEndOfStream` is `true`. This will be less than `minimumBytes` when the end of the stream is reached and `throwOnEndOfStream` is `false`. This can be less than the number of bytes allocated in the buffer if that many bytes are not currently available.</returns>
  public int ReadAtLeast(Span<byte> buffer, int minimumBytes, bool throwOnEndOfStream = true);

  /// <summary>Asynchronously reads at least a minimum number of bytes from the current stream, advances the position within the stream by the number of bytes read, and monitors cancellation requests.</summary>
  /// <param name="buffer">The region of memory to write the data into.</param>
  /// <param name="minimumBytes">The minimum number of bytes to read into the buffer.</param>
  /// <param name="throwOnEndOfStream">`true` to throw an exception if the end of the stream is reached before reading `minimumBytes` of bytes; `false` to return less than `minimumBytes` when the end of the stream is reached. The default is `true`.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`minimumBytes` is negative, or is greater than the length of `buffer`.</exception>
  /// <exception cref="T:System.IO.EndOfStreamException">`throwOnEndOfStream` is `true` and the end of the stream is reached before reading `minimumBytes` bytes of data.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous read operation. The value of its `System.Threading.Tasks.ValueTask.Result` property contains the total number of bytes read into the buffer. This is guaranteed to be greater than or equal to `minimumBytes` when `throwOnEndOfStream` is `true`. This will be less than `minimumBytes` when the end of the stream is reached and `throwOnEndOfStream` is `false`. This can be less than the number of bytes allocated in the buffer if that many bytes are not currently available.</returns>
  public ValueTask<int> ReadAtLeastAsync(Memory<byte> buffer, int minimumBytes, bool throwOnEndOfStream = true, CancellationToken cancellationToken = default);

  /// <summary>Reads a byte from the stream and advances the position within the stream by one byte, or returns -1 if at the end of the stream.</summary>
  /// <exception cref="T:System.NotSupportedException">The stream does not support reading.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Methods were called after the stream was closed.</exception>
  /// <returns>The unsigned byte cast to an `System.Int32`, or -1 if at the end of the stream.</returns>
  public int ReadByte();

  /// <summary>Reads `count` number of bytes from the current stream and advances the position within the stream.</summary>
  /// <param name="buffer">An array of bytes. When this method returns, the buffer contains the specified byte array with the values between `offset` and (`offset` + `count` - 1) replaced by the bytes read from the current stream.</param>
  /// <param name="offset">The byte offset in `buffer` at which to begin storing the data read from the current stream.</param>
  /// <param name="count">The number of bytes to be read from the current stream.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is outside the bounds of `buffer`. -or- `count` is negative. -or- The range specified by the combination of `offset` and `count` exceeds the length of `buffer`.</exception>
  /// <exception cref="T:System.IO.EndOfStreamException">The end of the stream is reached before reading `count` number of bytes.</exception>
  public void ReadExactly(byte[] buffer, int offset, int count);

  /// <summary>Reads bytes from the current stream and advances the position within the stream until the `buffer` is filled.</summary>
  /// <param name="buffer">A region of memory. When this method returns, the contents of this region are replaced by the bytes read from the current stream.</param>
  /// <exception cref="T:System.IO.EndOfStreamException">The end of the stream is reached before filling the `buffer`.</exception>
  public void ReadExactly(Span<byte> buffer);

  /// <summary>Asynchronously reads `count` number of bytes from the current stream, advances the position within the stream, and monitors cancellation requests.</summary>
  /// <param name="buffer">The buffer to write the data into.</param>
  /// <param name="offset">The byte offset in `buffer` at which to begin writing data from the stream.</param>
  /// <param name="count">The number of bytes to be read from the current stream.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is outside the bounds of `buffer`. -or- `count` is negative. -or- The range specified by the combination of `offset` and `count` exceeds the length of `buffer`.</exception>
  /// <exception cref="T:System.IO.EndOfStreamException">The end of the stream is reached before reading `count` number of bytes.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous read operation.</returns>
  public ValueTask ReadExactlyAsync(byte[] buffer, int offset, int count, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously reads bytes from the current stream, advances the position within the stream until the `buffer` is filled, and monitors cancellation requests.</summary>
  /// <param name="buffer">The buffer to write the data into.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.IO.EndOfStreamException">The end of the stream is reached before filling the `buffer`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous read operation.</returns>
  public ValueTask ReadExactlyAsync(Memory<byte> buffer, CancellationToken cancellationToken = default);

  /// <summary>When overridden in a derived class, sets the position within the current stream.</summary>
  /// <param name="offset">A byte offset relative to the `origin` parameter.</param>
  /// <param name="origin">A value of type `System.IO.SeekOrigin` indicating the reference point used to obtain the new position.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <exception cref="T:System.NotSupportedException">The stream does not support seeking, such as if the stream is constructed from a pipe or console output.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Methods were called after the stream was closed.</exception>
  /// <returns>The new position within the current stream.</returns>
  public long Seek(long offset, SeekOrigin origin);

  /// <summary>When overridden in a derived class, sets the length of the current stream.</summary>
  /// <param name="value">The desired length of the current stream in bytes.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <exception cref="T:System.NotSupportedException">The stream does not support both writing and seeking, such as if the stream is constructed from a pipe or console output.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Methods were called after the stream was closed.</exception>
  public void SetLength(long value);

  /// <summary>Creates a thread-safe (synchronized) wrapper around the specified `System.IO.Stream` object.</summary>
  /// <param name="stream">The `System.IO.Stream` object to synchronize.</param>
  /// <exception cref="T:System.ArgumentNullException">`stream` is `null`.</exception>
  /// <returns>A thread-safe `System.IO.Stream` object.</returns>
  public static Stream Synchronized(Stream stream);

  /// <summary>When overridden in a derived class, writes a sequence of bytes to the current stream and advances the current position within this stream by the number of bytes written.</summary>
  /// <param name="buffer">An array of bytes. This method copies `count` bytes from `buffer` to the current stream.</param>
  /// <param name="offset">The zero-based byte offset in `buffer` at which to begin copying bytes to the current stream.</param>
  /// <param name="count">The number of bytes to be written to the current stream.</param>
  /// <exception cref="T:System.ArgumentException">The sum of `offset` and `count` is greater than the buffer length.</exception>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `count` is negative.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred, such as the specified file cannot be found.</exception>
  /// <exception cref="T:System.NotSupportedException">The stream does not support writing.</exception>
  /// <exception cref="T:System.ObjectDisposedException">`System.IO.Stream.Write(System.Byte[],System.Int32,System.Int32)` was called after the stream was closed.</exception>
  public void Write(byte[] buffer, int offset, int count);

  /// <summary>When overridden in a derived class, writes a sequence of bytes to the current stream and advances the current position within this stream by the number of bytes written.</summary>
  /// <param name="buffer">A region of memory. This method copies the contents of this region to the current stream.</param>
  public void Write(ReadOnlySpan<byte> buffer);

  /// <summary>Asynchronously writes a sequence of bytes to the current stream and advances the current position within this stream by the number of bytes written.</summary>
  /// <param name="buffer">The buffer to write data from.</param>
  /// <param name="offset">The zero-based byte offset in `buffer` from which to begin copying bytes to the stream.</param>
  /// <param name="count">The maximum number of bytes to write.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `count` is negative.</exception>
  /// <exception cref="T:System.ArgumentException">The sum of `offset` and `count` is larger than the buffer length.</exception>
  /// <exception cref="T:System.NotSupportedException">The stream does not support writing.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream has been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The stream is currently in use by a previous write operation.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteAsync(byte[] buffer, int offset, int count);

  /// <summary>Asynchronously writes a sequence of bytes to the current stream, advances the current position within this stream by the number of bytes written, and monitors cancellation requests.</summary>
  /// <param name="buffer">The buffer to write data from.</param>
  /// <param name="offset">The zero-based byte offset in `buffer` from which to begin copying bytes to the stream.</param>
  /// <param name="count">The maximum number of bytes to write.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `count` is negative.</exception>
  /// <exception cref="T:System.ArgumentException">The sum of `offset` and `count` is larger than the buffer length.</exception>
  /// <exception cref="T:System.NotSupportedException">The stream does not support writing.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream has been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The stream is currently in use by a previous write operation.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteAsync(byte[] buffer, int offset, int count, CancellationToken cancellationToken);

  /// <summary>Asynchronously writes a sequence of bytes to the current stream, advances the current position within this stream by the number of bytes written, and monitors cancellation requests.</summary>
  /// <param name="buffer">The region of memory to write data from.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public ValueTask WriteAsync(ReadOnlyMemory<byte> buffer, CancellationToken cancellationToken = default);

  /// <summary>Writes a byte to the current position in the stream and advances the position within the stream by one byte.</summary>
  /// <param name="value">The byte to write to the stream.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <exception cref="T:System.NotSupportedException">The stream does not support writing, or the stream is already closed.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Methods were called after the stream was closed.</exception>
  public void WriteByte(byte value);
}
