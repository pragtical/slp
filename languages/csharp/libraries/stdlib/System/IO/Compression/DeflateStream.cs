using System.IO.Compression;

/// <summary>Provides methods and properties for compressing and decompressing streams by using the Deflate algorithm.</summary>
public class DeflateStream : Stream {

  /// <summary>Gets a reference to the underlying stream.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The underlying stream is closed.</exception>
  /// <returns>A stream object that represents the underlying stream.</returns>
  public Stream BaseStream { get; }

  /// <summary>Gets a value indicating whether the stream supports reading while decompressing a file.</summary>
  /// <returns>`true` if the `System.IO.Compression.CompressionMode` value is `Decompress`, and the underlying stream is opened and supports reading; otherwise, `false`.</returns>
  public bool CanRead { get; }

  /// <summary>Gets a value indicating whether the stream supports seeking.</summary>
  /// <returns>`false` in all cases.</returns>
  public bool CanSeek { get; }

  /// <summary>Gets a value indicating whether the stream supports writing.</summary>
  /// <returns>`true` if the `System.IO.Compression.CompressionMode` value is `Compress`, and the underlying stream supports writing and is not closed; otherwise, `false`.</returns>
  public bool CanWrite { get; }

  /// <summary>This property is not supported and always throws a `System.NotSupportedException`.</summary>
  /// <exception cref="T:System.NotSupportedException">This property is not supported on this stream.</exception>
  /// <returns>A long value.</returns>
  public long Length { get; }

  /// <summary>This property is not supported and always throws a `System.NotSupportedException`.</summary>
  /// <exception cref="T:System.NotSupportedException">This property is not supported on this stream.</exception>
  /// <returns>A long value.</returns>
  public long Position { get; set; }

  /// <summary>Initializes a new instance of the `System.IO.Compression.DeflateStream` class by using the specified stream and compression level.</summary>
  /// <param name="stream">The stream to which compressed data is written.</param>
  /// <param name="compressionLevel">One of the enumeration values that indicates whether to emphasize speed or compression efficiency when compressing data to the stream.</param>
  /// <exception cref="T:System.ArgumentNullException">`stream` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The stream does not support write operations such as compression. (The `System.IO.Stream.CanWrite` property on the stream object is `false`.)</exception>
  public DeflateStream(Stream stream, CompressionLevel compressionLevel);

  /// <summary>Initializes a new instance of the `System.IO.Compression.DeflateStream` class by using the specified stream and compression level, and optionally leaves the stream open.</summary>
  /// <param name="stream">The stream to which compressed data is written.</param>
  /// <param name="compressionLevel">One of the enumeration values that indicates whether to emphasize speed or compression efficiency when compressing data to the stream.</param>
  /// <param name="leaveOpen">`true` to leave the stream object open after disposing the `System.IO.Compression.DeflateStream` object; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`stream` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The stream does not support write operations such as compression. (The `System.IO.Stream.CanWrite` property on the stream object is `false`.)</exception>
  public DeflateStream(Stream stream, CompressionLevel compressionLevel, bool leaveOpen);

  /// <summary>Initializes a new instance of the `System.IO.Compression.DeflateStream` class by using the specified stream and compression mode.</summary>
  /// <param name="stream">The stream to which compressed data is written or from which data to decompress is read.</param>
  /// <param name="mode">One of the enumeration values that indicates whether to compress data to the stream or decompress data from the stream.</param>
  /// <exception cref="T:System.ArgumentNullException">`stream` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`mode` is not a valid `System.IO.Compression.CompressionMode` value. -or- `System.IO.Compression.CompressionMode` is `System.IO.Compression.CompressionMode.Compress` and `System.IO.Stream.CanWrite` is `false`. -or- `System.IO.Compression.CompressionMode` is `System.IO.Compression.CompressionMode.Decompress` and `System.IO.Stream.CanRead` is `false`.</exception>
  public DeflateStream(Stream stream, CompressionMode mode);

  /// <summary>Initializes a new instance of the `System.IO.Compression.DeflateStream` class by using the specified stream and compression mode, and optionally leaves the stream open.</summary>
  /// <param name="stream">The stream to which compressed data is written or from which data to decompress is read.</param>
  /// <param name="mode">One of the enumeration values that indicates whether to compress data to the stream or decompress data from the stream.</param>
  /// <param name="leaveOpen">`true` to leave the stream open after disposing the `System.IO.Compression.DeflateStream` object; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`stream` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`mode` is not a valid `System.IO.Compression.CompressionMode` value. -or- `System.IO.Compression.CompressionMode` is `System.IO.Compression.CompressionMode.Compress` and `System.IO.Stream.CanWrite` is `false`. -or- `System.IO.Compression.CompressionMode` is `System.IO.Compression.CompressionMode.Decompress` and `System.IO.Stream.CanRead` is `false`.</exception>
  public DeflateStream(Stream stream, CompressionMode mode, bool leaveOpen);

  /// <summary>Initializes a new instance of the `System.IO.Compression.DeflateStream` class by using the specified stream, compression options, and optionally leaves the stream open.</summary>
  /// <param name="stream">The stream to which compressed data is written.</param>
  /// <param name="compressionOptions">The options for fine tuning the compression stream.</param>
  /// <param name="leaveOpen">`true` to leave the stream object open after disposing the `System.IO.Compression.DeflateStream` object; otherwise, `false`</param>
  /// <exception cref="T:System.ArgumentNullException">`stream` or `compressionOptions` is `null`.</exception>
  public DeflateStream(Stream stream, ZLibCompressionOptions compressionOptions, bool leaveOpen = false);

  /// <summary>Begins an asynchronous read operation. (Consider using the `System.IO.Stream.ReadAsync(System.Byte[],System.Int32,System.Int32)` method instead.)</summary>
  /// <param name="buffer">The byte array to read the data into.</param>
  /// <param name="offset">The byte offset at which to begin reading data from the stream.</param>
  /// <param name="count">The maximum number of bytes to read.</param>
  /// <param name="asyncCallback">An optional asynchronous callback, to be called when the read operation is complete.</param>
  /// <param name="asyncState">A user-provided object that distinguishes this particular asynchronous read request from other requests.</param>
  /// <exception cref="T:System.IO.IOException">The method tried to read asynchronously past the end of the stream, or a disk error occurred.</exception>
  /// <exception cref="T:System.ArgumentException">One or more of the arguments is invalid.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Methods were called after the stream was closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The current `System.IO.Compression.DeflateStream` implementation does not support the read operation.</exception>
  /// <exception cref="T:System.InvalidOperationException">This call cannot be completed.</exception>
  /// <returns>An object that represents the asynchronous read operation, which could still be pending.</returns>
  public IAsyncResult BeginRead(byte[] buffer, int offset, int count, AsyncCallback asyncCallback, object asyncState);

  /// <summary>Begins an asynchronous write operation. (Consider using the `System.IO.Stream.WriteAsync(System.Byte[],System.Int32,System.Int32)` method instead.)</summary>
  /// <param name="buffer">The buffer to write data from.</param>
  /// <param name="offset">The byte offset to begin writing from.</param>
  /// <param name="count">The maximum number of bytes to write.</param>
  /// <param name="asyncCallback">An optional asynchronous callback, to be called when the write operation is complete.</param>
  /// <param name="asyncState">A user-provided object that distinguishes this particular asynchronous write request from other requests.</param>
  /// <exception cref="T:System.IO.IOException">The method tried to write asynchronously past the end of the stream, or a disk error occurred.</exception>
  /// <exception cref="T:System.ArgumentException">One or more of the arguments is invalid.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Methods were called after the stream was closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The current `System.IO.Compression.DeflateStream` implementation does not support the write operation.</exception>
  /// <exception cref="T:System.InvalidOperationException">The write operation cannot be performed because the stream is closed.</exception>
  /// <returns>An object that represents the asynchronous write operation, which could still be pending.</returns>
  public IAsyncResult BeginWrite(byte[] buffer, int offset, int count, AsyncCallback asyncCallback, object asyncState);

  /// <summary>Reads the bytes from the current Deflate stream and writes them to another stream, using a specified buffer size.</summary>
  /// <param name="destination">The stream to which the contents of the current Deflate stream will be copied.</param>
  /// <param name="bufferSize">The size of the buffer. This value must be greater than zero. The default size is 81920.</param>
  public void CopyTo(Stream destination, int bufferSize);

  /// <summary>Asynchronously reads the bytes from the current Deflate stream and writes them to another stream, using a specified buffer size.</summary>
  /// <param name="destination">The stream to which the contents of the current Deflate stream will be copied.</param>
  /// <param name="bufferSize">The size, in bytes, of the buffer. This value must be greater than zero. The default size is 81920.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous copy operation.</returns>
  public Task CopyToAsync(Stream destination, int bufferSize, CancellationToken cancellationToken);

  /// <summary>Asynchronously releases the unmanaged resources used by the `System.IO.Compression.DeflateStream`.</summary>
  /// <returns>A task that represents the asynchronous dispose operation.</returns>
  public ValueTask DisposeAsync();

  /// <summary>Waits for the pending asynchronous read to complete. (Consider using the `System.IO.Stream.ReadAsync(System.Byte[],System.Int32,System.Int32)` method instead.)</summary>
  /// <param name="asyncResult">The reference to the pending asynchronous request to finish.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`asyncResult` did not originate from a `System.IO.Compression.DeflateStream.BeginRead(System.Byte[],System.Int32,System.Int32,System.AsyncCallback,System.Object)` method on the current stream.</exception>
  /// <exception cref="T:System.SystemException">An exception was thrown during a call to `System.Threading.WaitHandle.WaitOne`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The end call is invalid because asynchronous read operations for this stream are not yet complete. -or- The stream is `null`.</exception>
  /// <returns>The number of bytes read from the stream, between 0 (zero) and the number of bytes you requested. `System.IO.Compression.DeflateStream` returns 0 only at the end of the stream; otherwise, it blocks until at least one byte is available.</returns>
  public int EndRead(IAsyncResult asyncResult);

  /// <summary>Ends an asynchronous write operation. (Consider using the `System.IO.Stream.WriteAsync(System.Byte[],System.Int32,System.Int32)` method instead.)</summary>
  /// <param name="asyncResult">A reference to the outstanding asynchronous I/O request.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`asyncResult` did not originate from a `System.IO.Compression.DeflateStream.BeginWrite(System.Byte[],System.Int32,System.Int32,System.AsyncCallback,System.Object)` method on the current stream.</exception>
  /// <exception cref="T:System.Exception">An exception was thrown during a call to `System.Threading.WaitHandle.WaitOne`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The stream is `null`. -or- The end write call is invalid.</exception>
  public void EndWrite(IAsyncResult asyncResult);

  /// <summary>The current implementation of this method has no functionality.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  public void Flush();

  /// <summary>Asynchronously clears all buffers for this Deflate stream, causes any buffered data to be written to the underlying device, and monitors cancellation requests.</summary>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous flush operation.</returns>
  public Task FlushAsync(CancellationToken cancellationToken);

  /// <summary>Reads a number of decompressed bytes into the specified byte array.</summary>
  /// <param name="buffer">The array to store decompressed bytes.</param>
  /// <param name="offset">The byte offset at which the read bytes will be placed.</param>
  /// <param name="count">The maximum number of decompressed bytes to read.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` or `buffer` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.IO.Compression.CompressionMode` value was `Compress` when the object was created. -or- The underlying stream does not support reading.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `count` is less than zero. -or- `array` or `buffer` length minus the index starting point is less than `count`.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">The data is in an invalid format.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <returns>The number of bytes that were read into the byte array.</returns>
  public int Read(byte[] buffer, int offset, int count);

  /// <summary>Reads a sequence of bytes from the current Deflate stream into a byte span and advances the position within the Deflate stream by the number of bytes read.</summary>
  /// <param name="buffer">A region of memory. When this method returns, the contents of this region are replaced by the bytes read from the current source.</param>
  /// <returns>The total number of bytes read into the buffer. This can be less than the number of bytes allocated in the buffer if that many bytes are not currently available, or zero (0) if the end of the stream has been reached.</returns>
  public int Read(Span<byte> buffer);

  /// <summary>Asynchronously reads a sequence of bytes from the current Deflate stream, writes them to a byte array, advances the position within the Deflate stream by the number of bytes read, and monitors cancellation requests.</summary>
  /// <param name="buffer">The buffer to write the data into.</param>
  /// <param name="offset">The byte offset at which to begin writing data from the Deflate stream.</param>
  /// <param name="count">The maximum number of bytes to read.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous read operation, which wraps the total number of bytes read into the buffer. The result value can be less than the number of bytes requested if the number of bytes currently available is less than the requested number, or it can be 0 (zero) if the end of the Deflate stream has been reached.</returns>
  public Task<int> ReadAsync(byte[] buffer, int offset, int count, CancellationToken cancellationToken);

  /// <summary>Asynchronously reads a sequence of bytes from the current Deflate stream, writes them to a byte memory range, advances the position within the Deflate stream by the number of bytes read, and monitors cancellation requests.</summary>
  /// <param name="buffer">The region of memory to write the data into.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous read operation, which wraps the total number of bytes read into the buffer. The result value can be less than the number of bytes allocated in the buffer if that many bytes are not currently available, or it can be 0 (zero) if the end of the Deflate stream has been reached.</returns>
  public ValueTask<int> ReadAsync(Memory<byte> buffer, CancellationToken cancellationToken = default);

  /// <summary>Reads a byte from the Deflate stream and advances the position within the stream by one byte, or returns -1 if at the end of the Deflate stream.</summary>
  /// <returns>The unsigned byte cast to an `System.Int32`, or -1 if at the end of the stream.</returns>
  public int ReadByte();

  /// <summary>This operation is not supported and always throws a `System.NotSupportedException`.</summary>
  /// <param name="offset">The location in the stream.</param>
  /// <param name="origin">One of the `System.IO.SeekOrigin` values.</param>
  /// <exception cref="T:System.NotSupportedException">This property is not supported on this stream.</exception>
  /// <returns>A long value.</returns>
  public long Seek(long offset, SeekOrigin origin);

  /// <summary>This operation is not supported and always throws a `System.NotSupportedException`.</summary>
  /// <param name="value">The length of the stream.</param>
  /// <exception cref="T:System.NotSupportedException">This property is not supported on this stream.</exception>
  public void SetLength(long value);

  /// <summary>Writes compressed bytes to the underlying stream from the specified byte array.</summary>
  /// <param name="buffer">The buffer that contains the data to compress.</param>
  /// <param name="offset">The byte offset from which the bytes will be read.</param>
  /// <param name="count">The maximum number of bytes to write.</param>
  public void Write(byte[] buffer, int offset, int count);

  /// <summary>Writes a sequence of bytes to the current Deflate stream and advances the current position within this Deflate stream by the number of bytes written.</summary>
  /// <param name="buffer">A region of memory. This method copies the contents of this region to the current Deflate stream.</param>
  public void Write(ReadOnlySpan<byte> buffer);

  /// <summary>Asynchronously writes compressed bytes to the underlying Deflate stream from the specified byte array.</summary>
  /// <param name="buffer">The buffer that contains the data to compress.</param>
  /// <param name="offset">The zero-based byte offset from which to begin copying bytes to the Deflate stream.</param>
  /// <param name="count">The maximum number of bytes to write.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteAsync(byte[] buffer, int offset, int count, CancellationToken cancellationToken);

  /// <summary>Asynchronously writes compressed bytes to the underlying Deflate stream from the specified read-only memory region.</summary>
  /// <param name="buffer">The region of memory to write data from.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public ValueTask WriteAsync(ReadOnlyMemory<byte> buffer, CancellationToken cancellationToken = default);

  /// <summary>Writes a byte to the current Deflate stream and advances the current position within this Deflate stream by one.</summary>
  /// <param name="value">A byte to write to the stream.</param>
  public void WriteByte(byte value);
}
