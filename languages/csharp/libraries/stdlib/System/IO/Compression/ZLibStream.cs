using System.IO.Compression;

/// <summary>Provides methods and properties used to compress and decompress streams by using the zlib data format specification.</summary>
public class ZLibStream : Stream {

  /// <summary>Gets a reference to the underlying stream.</summary>
  public Stream BaseStream { get; }

  /// <summary>Gets a value indicating whether the stream supports reading.</summary>
  /// <returns>`true` if the stream supports reading; `false` otherwise.</returns>
  public bool CanRead { get; }

  /// <summary>Gets a value indicating whether the stream supports seeking.</summary>
  /// <returns>`true` if the stream supports seeking; `false` otherwise.</returns>
  public bool CanSeek { get; }

  /// <summary>Gets a value indicating whether the stream supports writing.</summary>
  /// <returns>`true` if the stream supports writing; `false` otherwise.</returns>
  public bool CanWrite { get; }

  /// <summary>This property is not supported and always throws a `System.NotSupportedException`.</summary>
  /// <returns>This property is not supported and always throws a `System.NotSupportedException`.</returns>
  public long Length { get; }

  /// <summary>This property is not supported and always throws a `System.NotSupportedException`.</summary>
  /// <returns>This property is not supported and always throws a `System.NotSupportedException`.</returns>
  public long Position { get; set; }

  /// <summary>Initializes a new instance of the `System.IO.Compression.ZLibStream` class by using the specified stream and compression level.</summary>
  /// <param name="stream">The stream to which compressed data is written.</param>
  /// <param name="compressionLevel">One of the enumeration values that indicates whether to emphasize speed or compression efficiency when compressing data to the stream.</param>
  public ZLibStream(Stream stream, CompressionLevel compressionLevel);

  /// <summary>Initializes a new instance of the `System.IO.Compression.ZLibStream` class by using the specified stream, compression level, and whether to leave the `stream` open.</summary>
  /// <param name="stream">The stream to which compressed data is written.</param>
  /// <param name="compressionLevel">One of the enumeration values that indicates whether to emphasize speed or compression efficiency when compressing data to the stream.</param>
  /// <param name="leaveOpen">`true` to leave the stream object open after disposing the `System.IO.Compression.ZLibStream` object; otherwise, `false`.</param>
  public ZLibStream(Stream stream, CompressionLevel compressionLevel, bool leaveOpen);

  /// <summary>Initializes a new instance of the `System.IO.Compression.ZLibStream` class by using the specified stream and compression mode.</summary>
  /// <param name="stream">The stream to which compressed data is written or from which data to decompress is read.</param>
  /// <param name="mode">One of the enumeration values that indicates whether to compress data to the stream or decompress data from the stream.</param>
  public ZLibStream(Stream stream, CompressionMode mode);

  /// <summary>Initializes a new instance of the `System.IO.Compression.ZLibStream` class by using the specified stream, compression mode, and whether to leave the `stream` open.</summary>
  /// <param name="stream">The stream to which compressed data is written or from which data to decompress is read.</param>
  /// <param name="mode">One of the enumeration values that indicates whether to compress data to the stream or decompress data from the stream.</param>
  /// <param name="leaveOpen">`true` to leave the stream object open after disposing the `System.IO.Compression.ZLibStream` object; otherwise, `false`.</param>
  public ZLibStream(Stream stream, CompressionMode mode, bool leaveOpen);

  /// <summary>Initializes a new instance of the `System.IO.Compression.ZLibStream` class by using the specified stream and compression options, and optionally leaves the stream open.</summary>
  /// <param name="stream">The stream to which compressed data is written.</param>
  /// <param name="compressionOptions">The ZLib options for fine tuning the compression stream.</param>
  /// <param name="leaveOpen">`true` to leave the stream object open after disposing the `System.IO.Compression.ZLibStream` object; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`stream` or `compressionOptions` is `null`.</exception>
  public ZLibStream(Stream stream, ZLibCompressionOptions compressionOptions, bool leaveOpen = false);

  /// <summary>Begins an asynchronous read operation.</summary>
  /// <param name="buffer">The byte array to read the data into.</param>
  /// <param name="offset">The byte offset in `buffer` at which to begin reading data from the stream.</param>
  /// <param name="count">The maximum number of bytes to read.</param>
  /// <param name="asyncCallback">An optional asynchronous callback, to be called when the read operation is complete.</param>
  /// <param name="asyncState">A user-provided object that distinguishes this particular asynchronous read request from other requests.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is less than zero. -or- `offset` and `count` were out of bounds for the array. -or- `count` is greater than the number of elements from `offset` to the end of `buffer`.</exception>
  /// <returns>An object that represents the asynchronous read operation, which could still be pending.</returns>
  public IAsyncResult BeginRead(byte[] buffer, int offset, int count, AsyncCallback asyncCallback, object asyncState);

  /// <summary>Begins an asynchronous write operation.</summary>
  /// <param name="buffer">The buffer to write data from.</param>
  /// <param name="offset">The byte offset in `buffer` to begin writing from.</param>
  /// <param name="count">The maximum number of bytes to write.</param>
  /// <param name="asyncCallback">An optional asynchronous callback, to be called when the write operation is complete.</param>
  /// <param name="asyncState">A user-provided object that distinguishes this particular asynchronous write request from other requests.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is less than zero. -or- `offset` and `count` were out of bounds for the array. -or- `count` is greater than the number of elements from `offset` to the end of `buffer`.</exception>
  /// <returns>An object that represents the asynchronous write operation, which could still be pending.</returns>
  public IAsyncResult BeginWrite(byte[] buffer, int offset, int count, AsyncCallback asyncCallback, object asyncState);

  /// <summary>Reads the bytes from the current stream and writes them to another stream, using the specified buffer size.</summary>
  /// <param name="destination">The stream to which the contents of the current stream will be copied.</param>
  /// <param name="bufferSize">The size of the buffer. This value must be greater than zero.</param>
  /// <exception cref="T:System.ArgumentNullException">`destination` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`bufferSize` is not a positive number.</exception>
  /// <exception cref="T:System.NotSupportedException">The stream does not support writing.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  public void CopyTo(Stream destination, int bufferSize);

  /// <summary>Asynchronously reads the bytes from the current stream and writes them to another stream, using a specified buffer size and cancellation token.</summary>
  /// <param name="destination">The stream to which the contents of the current stream will be copied.</param>
  /// <param name="bufferSize">The size, in bytes, of the buffer. This value must be greater than zero.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentNullException">`destination` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`bufferSize` is not a positive number.</exception>
  /// <exception cref="T:System.NotSupportedException">The stream does not support reading or writing.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <exception cref="T:System.InvalidOperationException">Only one asynchronous reader or writer is allowed at a time.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous copy operation.</returns>
  public Task CopyToAsync(Stream destination, int bufferSize, CancellationToken cancellationToken);

  /// <summary>Asynchronously releases all resources used by the stream.</summary>
  /// <returns>A task that represents the completion of the disposal operation.</returns>
  public ValueTask DisposeAsync();

  /// <summary>Waits for the pending asynchronous read to complete.</summary>
  /// <param name="asyncResult">The reference to the pending asynchronous request to finish.</param>
  /// <returns>The number of bytes that were read into the byte array.</returns>
  public int EndRead(IAsyncResult asyncResult);

  /// <summary>Ends an asynchronous write operation.</summary>
  /// <param name="asyncResult">The reference to the pending asynchronous request to finish.</param>
  public void EndWrite(IAsyncResult asyncResult);

  /// <summary>Flushes the internal buffers.</summary>
  public void Flush();

  /// <summary>Asynchronously clears all buffers for this stream, causes any buffered data to be written to the underlying device, and monitors cancellation requests.</summary>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous flush operation.</returns>
  public Task FlushAsync(CancellationToken cancellationToken);

  /// <summary>Reads a number of decompressed bytes into the specified byte array.</summary>
  /// <param name="buffer">The byte array to read the data into.</param>
  /// <param name="offset">The byte offset in array at which to begin reading data from the stream.</param>
  /// <param name="count">The maximum number of bytes to read.</param>
  /// <returns>The number of bytes that were read into the byte array.</returns>
  public int Read(byte[] buffer, int offset, int count);

  /// <summary>Reads a number of decompressed bytes into the specified byte span.</summary>
  /// <param name="buffer">The span to read the data into.</param>
  /// <returns>The number of bytes that were read into the byte span.</returns>
  public int Read(Span<byte> buffer);

  /// <summary>Asynchronously reads a sequence of bytes from the current stream, advances the position within the stream by the number of bytes read, and monitors cancellation requests.</summary>
  /// <param name="buffer">The byte array to read the data into.</param>
  /// <param name="offset">The byte offset in array at which to begin reading data from the stream.</param>
  /// <param name="count">The maximum number of bytes to read.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous completion of the operation.</returns>
  public Task<int> ReadAsync(byte[] buffer, int offset, int count, CancellationToken cancellationToken);

  /// <summary>Asynchronously reads a sequence of bytes from the current stream, advances the position within the stream by the number of bytes read, and monitors cancellation requests.</summary>
  /// <param name="buffer">The byte span to read the data into.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous completion of the operation.</returns>
  public ValueTask<int> ReadAsync(Memory<byte> buffer, CancellationToken cancellationToken = default);

  /// <summary>Reads a byte from the stream and advances the position within the stream by one byte, or returns -1 if at the end of the stream.</summary>
  /// <returns>The unsigned byte cast to an `System.Int32`, or -1 if at the end of the stream.</returns>
  public int ReadByte();

  /// <summary>This method is not supported and always throws a `System.NotSupportedException`.</summary>
  /// <param name="offset">Not supported.</param>
  /// <param name="origin">Not supported.</param>
  /// <returns>This method is not supported and always throws a `System.NotSupportedException`.</returns>
  public long Seek(long offset, SeekOrigin origin);

  /// <summary>This method is not supported and always throws a `System.NotSupportedException`.</summary>
  /// <param name="value">Not supported.</param>
  public void SetLength(long value);

  /// <summary>Writes compressed bytes to the underlying stream from the specified byte array.</summary>
  /// <param name="buffer">The buffer to write data from.</param>
  /// <param name="offset">The byte offset in buffer to begin writing from.</param>
  /// <param name="count">The maximum number of bytes to write.</param>
  public void Write(byte[] buffer, int offset, int count);

  /// <summary>Writes compressed bytes to the underlying stream from the specified byte span.</summary>
  /// <param name="buffer">The buffer to write data from.</param>
  public void Write(ReadOnlySpan<byte> buffer);

  /// <summary>Asynchronously writes a sequence of bytes to the current stream, advances the current position within this stream by the number of bytes written, and monitors cancellation requests.</summary>
  /// <param name="buffer">The buffer to write data from.</param>
  /// <param name="offset">The byte offset in buffer to begin writing from.</param>
  /// <param name="count">The maximum number of bytes to write.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous completion of the operation.</returns>
  public Task WriteAsync(byte[] buffer, int offset, int count, CancellationToken cancellationToken);

  /// <summary>Asynchronously writes a sequence of bytes to the current stream, advances the current position within this stream by the number of bytes written, and monitors cancellation requests.</summary>
  /// <param name="buffer">The buffer to write data from.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous completion of the operation.</returns>
  public ValueTask WriteAsync(ReadOnlyMemory<byte> buffer, CancellationToken cancellationToken = default);

  /// <summary>Writes a byte to the current position in the stream and advances the position within the stream by one byte.</summary>
  /// <param name="value">The byte to write to the stream.</param>
  public void WriteByte(byte value);
}
