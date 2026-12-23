using System.Security.Cryptography;

/// <summary>Defines a stream that links data streams to cryptographic transformations.</summary>
public class CryptoStream : Stream {

  /// <summary>Gets a value indicating whether the current `System.Security.Cryptography.CryptoStream` is readable.</summary>
  /// <returns>`true` if the current stream is readable; otherwise, `false`.</returns>
  public bool CanRead { get; }

  /// <summary>Gets a value indicating whether you can seek within the current `System.Security.Cryptography.CryptoStream`.</summary>
  /// <returns>Always `false`.</returns>
  public bool CanSeek { get; }

  /// <summary>Gets a value indicating whether the current `System.Security.Cryptography.CryptoStream` is writable.</summary>
  /// <returns>`true` if the current stream is writable; otherwise, `false`.</returns>
  public bool CanWrite { get; }

  /// <summary>Gets a value indicating whether the final buffer block has been written to the underlying stream.</summary>
  /// <returns>`true` if the final block has been flushed; otherwise, `false`.</returns>
  public bool HasFlushedFinalBlock { get; }

  /// <summary>Gets the length in bytes of the stream.</summary>
  /// <exception cref="T:System.NotSupportedException">This property is not supported.</exception>
  /// <returns>This property is not supported.</returns>
  public long Length { get; }

  /// <summary>Gets or sets the position within the current stream.</summary>
  /// <exception cref="T:System.NotSupportedException">This property is not supported.</exception>
  /// <returns>This property is not supported.</returns>
  public long Position { get; set; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.CryptoStream` class with a target data stream, the transformation to use, and the mode of the stream.</summary>
  /// <param name="stream">The stream on which to perform the cryptographic transformation.</param>
  /// <param name="transform">The cryptographic transformation that is to be performed on the stream.</param>
  /// <param name="mode">One of the `System.Security.Cryptography.CryptoStreamMode` values.</param>
  /// <exception cref="T:System.ArgumentException">`stream` is invalid.</exception>
  public CryptoStream(Stream stream, ICryptoTransform transform, CryptoStreamMode mode);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.CryptoStream` class.</summary>
  /// <param name="stream">The stream on which to perform the cryptographic transformation.</param>
  /// <param name="transform">The cryptographic transformation that is to be performed on the stream.</param>
  /// <param name="mode">The mode of the stream.</param>
  /// <param name="leaveOpen">`true` to not close the underlying stream when the `System.Security.Cryptography.CryptoStream` object is disposed; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentException">`mode` is invalid.</exception>
  public CryptoStream(Stream stream, ICryptoTransform transform, CryptoStreamMode mode, bool leaveOpen);

  /// <summary>Begins an asynchronous read operation. (Consider using `erload:System.Security.Cryptography.CryptoStream.ReadAsync` instead.)</summary>
  /// <param name="buffer">The buffer to read the data into.</param>
  /// <param name="offset">The byte offset in `buffer` at which to begin writing data read from the stream.</param>
  /// <param name="count">The maximum number of bytes to read.</param>
  /// <param name="callback">An optional asynchronous callback, to be called when the read is complete.</param>
  /// <param name="state">A user-provided object that distinguishes this particular asynchronous read request from other requests.</param>
  /// <exception cref="T:System.IO.IOException">Attempted an asynchronous read past the end of the stream, or a disk error occurred.</exception>
  /// <exception cref="T:System.ArgumentException">One or more of the arguments is invalid.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Methods were called after the stream was closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The current `Stream` implementation does not support the read operation.</exception>
  /// <returns>An `System.IAsyncResult` that represents the asynchronous read, which could still be pending.</returns>
  public IAsyncResult BeginRead(byte[] buffer, int offset, int count, AsyncCallback callback, object state);

  /// <summary>Begins an asynchronous write operation. (Consider using `erload:System.Security.Cryptography.CryptoStream.WriteAsync` instead.)</summary>
  /// <param name="buffer">The buffer to write data from.</param>
  /// <param name="offset">The byte offset in `buffer` from which to begin writing.</param>
  /// <param name="count">The maximum number of bytes to write.</param>
  /// <param name="callback">An optional asynchronous callback, to be called when the write is complete.</param>
  /// <param name="state">A user-provided object that distinguishes this particular asynchronous write request from other requests.</param>
  /// <exception cref="T:System.IO.IOException">Attempted an asynchronous write past the end of the stream, or a disk error occurred.</exception>
  /// <exception cref="T:System.ArgumentException">One or more of the arguments is invalid.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Methods were called after the stream was closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The current `Stream` implementation does not support the write operation.</exception>
  /// <returns>An `IAsyncResult` that represents the asynchronous write, which could still be pending.</returns>
  public IAsyncResult BeginWrite(byte[] buffer, int offset, int count, AsyncCallback callback, object state);

  /// <summary>Releases all resources used by the `System.Security.Cryptography.CryptoStream`.</summary>
  public void Clear();

  /// <summary>Reads the bytes from the underlying stream, applies the relevant cryptographic transforms, and writes the result to the destination stream.</summary>
  /// <param name="destination">The stream to which the contents of the current stream will be copied.</param>
  /// <param name="bufferSize">The size, in bytes, of the buffer to use for reading from the underlying stream. This value must be greater than zero. The default size is 81920 bytes.</param>
  /// <exception cref="T:System.ArgumentNullException">`destination` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`bufferSize` is negative or zero.</exception>
  /// <exception cref="T:System.NotSupportedException">The current stream does not support reading. -or- `destination` does not support writing.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Either the current stream or `destination` were closed before the `System.IO.Stream.CopyTo(System.IO.Stream)` method was called.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred during a cryptographic operation.</exception>
  public void CopyTo(Stream destination, int bufferSize);

  /// <summary>Asynchronously reads the bytes from the underlying stream, applies the relevant cryptographic transforms, and writes the result to the destination stream.</summary>
  /// <param name="destination">The stream to which the contents of the current stream will be copied.</param>
  /// <param name="bufferSize">The size, in bytes, of the buffer. This value must be greater than zero. The default size is 81920.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`destination` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`bufferSize` is negative or zero.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Either the current stream or the destination stream is disposed.</exception>
  /// <exception cref="T:System.NotSupportedException">The current stream does not support reading, or the destination stream does not support writing.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred during a cryptographic operation.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous copy operation.</returns>
  public Task CopyToAsync(Stream destination, int bufferSize, CancellationToken cancellationToken);

  /// <summary>Asynchronously releases the unmanaged resources used by the `System.Security.Cryptography.CryptoStream`.</summary>
  /// <returns>A task that represents the asynchronous dispose operation.</returns>
  public ValueTask DisposeAsync();

  /// <summary>Waits for the pending asynchronous read to complete. (Consider using `erload:System.Security.Cryptography.CryptoStream.ReadAsync` instead.)</summary>
  /// <param name="asyncResult">The reference to the pending asynchronous request to finish.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">A handle to the pending read operation is not available. -or- The pending operation does not support reading.</exception>
  /// <exception cref="T:System.InvalidOperationException">`asyncResult` did not originate from a `System.Security.Cryptography.CryptoStream.BeginRead(System.Byte[],System.Int32,System.Int32,System.AsyncCallback,System.Object)` method on the current stream.</exception>
  /// <exception cref="T:System.IO.IOException">The stream is closed or an internal error has occurred.</exception>
  /// <returns>The number of bytes read from the stream, between zero (0) and the number of bytes you requested. Streams return zero (0) only at the end of the stream, otherwise, they should block until at least one byte is available.</returns>
  public int EndRead(IAsyncResult asyncResult);

  /// <summary>Ends an asynchronous write operation. (Consider using `erload:System.Security.Cryptography.CryptoStream.WriteAsync` instead.)</summary>
  /// <param name="asyncResult">A reference to the outstanding asynchronous I/O request.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">A handle to the pending write operation is not available. -or- The pending operation does not support writing.</exception>
  /// <exception cref="T:System.InvalidOperationException">`asyncResult` did not originate from a `System.IO.Stream.BeginWrite(System.Byte[],System.Int32,System.Int32,System.AsyncCallback,System.Object)` method on the current stream.</exception>
  /// <exception cref="T:System.IO.IOException">The stream is closed or an internal error has occurred.</exception>
  public void EndWrite(IAsyncResult asyncResult);

  /// <summary>Clears all buffers for the current stream and causes any buffered data to be written to the underlying device.</summary>
  public void Flush();

  /// <summary>Clears all buffers for the current stream asynchronously, causes any buffered data to be written to the underlying device, and monitors cancellation requests.</summary>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ObjectDisposedException">The stream has been disposed.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous flush operation.</returns>
  public Task FlushAsync(CancellationToken cancellationToken);

  /// <summary>Updates the underlying data source or repository with the current state of the buffer, then clears the buffer.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key is corrupt which can cause invalid padding to the stream.</exception>
  /// <exception cref="T:System.NotSupportedException">The current stream is not writable. -or- The final block has already been transformed.</exception>
  public void FlushFinalBlock();

  /// <summary>Asynchronously updates the underlying data source or repository with the current state of the buffer, then clears the buffer.</summary>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous flush operation.</returns>
  public ValueTask FlushFinalBlockAsync(CancellationToken cancellationToken = default);

  /// <summary>Reads a sequence of bytes from the current stream and advances the position within the stream by the number of bytes read.</summary>
  /// <param name="buffer">An array of bytes. A maximum of `count` bytes are read from the current stream and stored in `buffer`.</param>
  /// <param name="offset">The byte offset in `buffer` at which to begin storing the data read from the current stream.</param>
  /// <param name="count">The maximum number of bytes to be read from the current stream.</param>
  /// <exception cref="T:System.NotSupportedException">The `System.Security.Cryptography.CryptoStreamMode` associated with current `System.Security.Cryptography.CryptoStream` object does not match the underlying stream. For example, this exception is thrown when using `System.Security.Cryptography.CryptoStreamMode.Read` with an underlying stream that is write only.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `count` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">The sum of the `count` and `offset` parameters is longer than the length of the buffer.</exception>
  /// <returns>The total number of bytes read into the buffer. This can be less than the number of bytes requested if that many bytes are not currently available, or zero if the end of the stream has been reached.</returns>
  public int Read(byte[] buffer, int offset, int count);

  /// <summary>Reads a sequence of bytes from the current stream asynchronously, advances the position within the stream by the number of bytes read, and monitors cancellation requests.</summary>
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
  /// <returns>A task that represents the asynchronous read operation. The value of the task object's `TResult` parameter contains the total number of bytes read into the buffer. The result can be less than the number of bytes requested if the number of bytes currently available is less than the requested number, or it can be 0 (zero) if the end of the stream has been reached.</returns>
  public Task<int> ReadAsync(byte[] buffer, int offset, int count, CancellationToken cancellationToken);

  /// <summary>Asynchronously reads a sequence of bytes from the current stream, advances the position within the stream by the number of bytes read, and monitors cancellation requests.</summary>
  /// <param name="buffer">The region of memory to write the data into.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.NotSupportedException">The `System.Security.Cryptography.CryptoStreamMode` associated with the current `System.Security.Cryptography.CryptoStream` object does not match the underlying stream. For example, this exception is thrown when using `System.Security.Cryptography.CryptoStreamMode.Read` with an underlying stream that's write only.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous read operation. The value of its `System.Threading.Tasks.ValueTask.Result` property contains the total number of bytes read into the buffer. The result value can be less than the number of bytes allocated in the buffer if that many bytes are not currently available, or it can be 0 (zero) if the end of the stream has been reached.</returns>
  public ValueTask<int> ReadAsync(Memory<byte> buffer, CancellationToken cancellationToken = default);

  /// <summary>Reads a byte from the stream and advances the position within the stream by one byte, or returns -1 if at the end of the stream.</summary>
  /// <exception cref="T:System.NotSupportedException">The stream does not support reading.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Methods were called after the stream was closed.</exception>
  /// <returns>The unsigned byte cast to an `System.Int32`, or -1 if at the end of the stream.</returns>
  public int ReadByte();

  /// <summary>Sets the position within the current stream.</summary>
  /// <param name="offset">A byte offset relative to the `origin` parameter.</param>
  /// <param name="origin">A `System.IO.SeekOrigin` object indicating the reference point used to obtain the new position.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not supported.</exception>
  /// <returns>This method is not supported.</returns>
  public long Seek(long offset, SeekOrigin origin);

  /// <summary>Sets the length of the current stream.</summary>
  /// <param name="value">The desired length of the current stream in bytes.</param>
  /// <exception cref="T:System.NotSupportedException">This property exists only to support inheritance from `System.IO.Stream`, and cannot be used.</exception>
  public void SetLength(long value);

  /// <summary>Writes a sequence of bytes to the current `System.Security.Cryptography.CryptoStream` and advances the current position within the stream by the number of bytes written.</summary>
  /// <param name="buffer">An array of bytes. This method copies `count` bytes from `buffer` to the current stream.</param>
  /// <param name="offset">The byte offset in `buffer` at which to begin copying bytes to the current stream.</param>
  /// <param name="count">The number of bytes to be written to the current stream.</param>
  /// <exception cref="T:System.NotSupportedException">The `System.Security.Cryptography.CryptoStreamMode` associated with current `System.Security.Cryptography.CryptoStream` object does not match the underlying stream. For example, this exception is thrown when using `System.Security.Cryptography.CryptoStreamMode.Write` with an underlying stream that is read only.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `count` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">The sum of the `count` and `offset` parameters is longer than the length of the buffer.</exception>
  public void Write(byte[] buffer, int offset, int count);

  /// <summary>Writes a sequence of bytes to the current stream asynchronously, advances the current position within the stream by the number of bytes written, and monitors cancellation requests.</summary>
  /// <param name="buffer">The buffer to write data from.</param>
  /// <param name="offset">The zero-based byte offset in `buffer` from which to begin writing bytes to the stream.</param>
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
  /// <exception cref="T:System.NotSupportedException">The `System.Security.Cryptography.CryptoStreamMode` associated with current `System.Security.Cryptography.CryptoStream` object does not match the underlying stream. For example, this exception is thrown when using `System.Security.Cryptography.CryptoStreamMode.Write` with an underlying stream that is read only.</exception>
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
