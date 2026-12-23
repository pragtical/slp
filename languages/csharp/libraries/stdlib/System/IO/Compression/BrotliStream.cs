using System.IO.Compression;

/// <summary>Provides methods and properties used to compress and decompress streams by using the Brotli data format specification.</summary>
public class BrotliStream : Stream {

  /// <summary>Gets a reference to the underlying stream.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The underlying stream is closed.</exception>
  /// <returns>A stream object that represents the underlying stream.</returns>
  public Stream BaseStream { get; }

  /// <summary>Gets a value indicating whether the stream supports reading while decompressing a file.</summary>
  /// <returns>`true` if the `System.IO.Compression.CompressionMode` value is `Decompress,` and the underlying stream supports reading and is not closed; otherwise, `false`.</returns>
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

  /// <summary>Initializes a new instance of the `System.IO.Compression.BrotliStream` class by using the specified stream and compression options, and optionally leaves the stream open.</summary>
  /// <param name="stream">The stream to which compressed data is written.</param>
  /// <param name="compressionOptions">The Brotli options for fine tuning the compression stream.</param>
  /// <param name="leaveOpen">`true` to leave the stream open after disposing the `System.IO.Compression.BrotliStream` object; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`stream` or `compressionOptions` is `null`.</exception>
  public BrotliStream(Stream stream, BrotliCompressionOptions compressionOptions, bool leaveOpen = false);

  /// <summary>Initializes a new instance of the `System.IO.Compression.BrotliStream` class by using the specified stream and compression level.</summary>
  /// <param name="stream">The stream to which compressed data is written.</param>
  /// <param name="compressionLevel">One of the enumeration values that indicates whether to emphasize speed or compression efficiency when compressing data to the stream.</param>
  /// <exception cref="T:System.ArgumentNullException">`stream` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">.NET 7 and later: `compressionLevel` is not defined in the `stem.IO.Compression.CompressionLevel` enumeration.</exception>
  public BrotliStream(Stream stream, CompressionLevel compressionLevel);

  /// <summary>Initializes a new instance of the `System.IO.Compression.BrotliStream` class by using the specified stream and compression level, and optionally leaves the stream open.</summary>
  /// <param name="stream">The stream to which compressed data is written.</param>
  /// <param name="compressionLevel">One of the enumeration values that indicates whether to emphasize speed or compression efficiency when compressing data to the stream.</param>
  /// <param name="leaveOpen">`true` to leave the stream open after disposing the `System.IO.Compression.BrotliStream` object; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`stream` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">.NET 7 and later: `compressionLevel` is not defined in the `stem.IO.Compression.CompressionLevel` enumeration.</exception>
  public BrotliStream(Stream stream, CompressionLevel compressionLevel, bool leaveOpen);

  /// <summary>Initializes a new instance of the `System.IO.Compression.BrotliStream` class by using the specified stream and compression mode.</summary>
  /// <param name="stream">The stream to which compressed data is written or from which data to decompress is read.</param>
  /// <param name="mode">One of the enumeration values that indicates whether to compress data to the stream or decompress data from the stream.</param>
  public BrotliStream(Stream stream, CompressionMode mode);

  /// <summary>Initializes a new instance of the `System.IO.Compression.BrotliStream` class by using the specified stream and compression mode, and optionally leaves the stream open.</summary>
  /// <param name="stream">The stream to which compressed data is written or from which data to decompress is read.</param>
  /// <param name="mode">One of the enumeration values that indicates whether to compress data to the stream or decompress data from the stream.</param>
  /// <param name="leaveOpen">`true` to leave the stream open after the `System.IO.Compression.BrotliStream` object is disposed; otherwise, `false`.</param>
  public BrotliStream(Stream stream, CompressionMode mode, bool leaveOpen);

  /// <summary>Begins an asynchronous read operation. (Consider using the `System.IO.Stream.ReadAsync(System.Byte[],System.Int32,System.Int32)` method instead.)</summary>
  /// <param name="buffer">The buffer from which data will be read.</param>
  /// <param name="offset">The byte offset in `buffer` at which to begin reading data from the stream.</param>
  /// <param name="count">To maximum number of bytes to read.</param>
  /// <param name="asyncCallback">An optional asynchronous callback, to be called when the read operation is complete.</param>
  /// <param name="asyncState">A user-provided object that distinguishes this particular asynchronous read request from other requests.</param>
  /// <exception cref="T:System.IO.IOException">The method tried to read asynchronously past the end of the stream, or a disk error occurred.</exception>
  /// <exception cref="T:System.ArgumentException">One or more of the arguments is invalid.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Methods were called after the stream was closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The current `System.IO.Compression.BrotliStream` implementation does not support the read operation.</exception>
  /// <exception cref="T:System.InvalidOperationException">This call cannot be completed.</exception>
  /// <returns>An object that represents the asynchronous read operation, which could still be pending.</returns>
  public IAsyncResult BeginRead(byte[] buffer, int offset, int count, AsyncCallback asyncCallback, object asyncState);

  /// <summary>Begins an asynchronous write operation. (Consider using the `System.IO.Stream.WriteAsync(System.Byte[],System.Int32,System.Int32)` method instead.)</summary>
  /// <param name="buffer">The buffer from which data will be written.</param>
  /// <param name="offset">The byte offset in `buffer` at which to begin writing data from the stream.</param>
  /// <param name="count">The maximum number of bytes to write.</param>
  /// <param name="asyncCallback">An optional asynchronous callback, to be called when the write operation is complete.</param>
  /// <param name="asyncState">A user-provided object that distinguishes this particular asynchronous write request from other requests.</param>
  /// <exception cref="T:System.IO.IOException">The method tried to write asynchronously past the end of the stream, or a disk error occurred.</exception>
  /// <exception cref="T:System.ArgumentException">One or more of the arguments is invalid.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Methods were called after the stream was closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The current `System.IO.Compression.BrotliStream` implementation does not support the write operation.</exception>
  /// <exception cref="T:System.InvalidOperationException">The write operation cannot be performed because the stream is closed.</exception>
  /// <returns>An object that represents the asynchronous write operation, which could still be pending.</returns>
  public IAsyncResult BeginWrite(byte[] buffer, int offset, int count, AsyncCallback asyncCallback, object asyncState);

  /// <summary>Asynchronously releases the unmanaged resources used by the `System.IO.Compression.BrotliStream`.</summary>
  /// <returns>A task that represents the asynchronous dispose operation.</returns>
  public ValueTask DisposeAsync();

  /// <summary>Waits for the pending asynchronous read to complete. (Consider using the `System.IO.Stream.ReadAsync(System.Byte[],System.Int32,System.Int32)` method instead.)</summary>
  /// <param name="asyncResult">The reference to the pending asynchronous request to finish.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`asyncResult` did not originate from a `System.IO.Compression.BrotliStream.BeginRead(System.Byte[],System.Int32,System.Int32,System.AsyncCallback,System.Object)` method on the current stream.</exception>
  /// <exception cref="T:System.InvalidOperationException">The end operation cannot be performed because the stream is closed.</exception>
  /// <returns>The number of bytes read from the stream, between 0 (zero) and the number of bytes you requested. `System.IO.Compression.BrotliStream` returns 0 only at the end of the stream; otherwise, it blocks until at least one byte is available.</returns>
  public int EndRead(IAsyncResult asyncResult);

  /// <summary>Handles the end of an asynchronous write operation. (Consider using the `System.IO.Stream.WriteAsync(System.Byte[],System.Int32,System.Int32)` method instead.)</summary>
  /// <param name="asyncResult">The object that represents the asynchronous call.</param>
  /// <exception cref="T:System.InvalidOperationException">The underlying stream is closed or `null`.</exception>
  public void EndWrite(IAsyncResult asyncResult);

  /// <summary>If the stream is not disposed, and the compression mode is set to compress, writes all the remaining encoder's data into this stream.</summary>
  /// <exception cref="T:System.IO.InvalidDataException">The encoder ran into invalid data.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is disposed.</exception>
  public void Flush();

  /// <summary>Asynchronously clears all buffers for this Brotli stream, causes any buffered data to be written to the underlying device, and monitors cancellation requests.</summary>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous flush operation.</returns>
  public Task FlushAsync(CancellationToken cancellationToken);

  /// <summary>Reads a number of decompressed bytes into the specified byte array.</summary>
  /// <param name="buffer">The array used to store decompressed bytes.</param>
  /// <param name="offset">The byte offset in `buffer` at which the read bytes will be placed.</param>
  /// <param name="count">The maximum number of decompressed bytes to read.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.IO.Compression.CompressionMode` value was `Compress` when the object was created, or there is already an active asynchronous operation on this stream.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `count` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">The `buffer` length minus the index starting point is less than `count`.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">The data is in an invalid format.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The underlying stream is null or closed.</exception>
  /// <returns>The number of bytes that were decompressed into the byte array. If the end of the stream has been reached, zero or the number of bytes read is returned.</returns>
  public int Read(byte[] buffer, int offset, int count);

  /// <summary>Reads a sequence of bytes from the current Brotli stream to a byte span and advances the position within the Brotli stream by the number of bytes read.</summary>
  /// <param name="buffer">A region of memory. When this method returns, the contents of this region are replaced by the bytes read from the current source.</param>
  /// <returns>The total number of bytes read into the buffer. This can be less than the number of bytes allocated in the buffer if that many bytes are not currently available, or zero (0) if the end of the stream has been reached.</returns>
  public int Read(Span<byte> buffer);

  /// <summary>Asynchronously reads a sequence of bytes from the current Brotli stream, writes them to a byte array starting at a specified index, advances the position within the Brotli stream by the number of bytes read, and monitors cancellation requests.</summary>
  /// <param name="buffer">The buffer to write the data into.</param>
  /// <param name="offset">The byte offset in `buffer` at which to begin writing data from the Brotli stream.</param>
  /// <param name="count">The maximum number of bytes to read.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous read operation, which wraps the total number of bytes read into the `buffer`. The result value can be less than the number of bytes requested if the number of bytes currently available is less than the requested number, or it can be 0 (zero) if the end of the Brotli stream has been reached.</returns>
  public Task<int> ReadAsync(byte[] buffer, int offset, int count, CancellationToken cancellationToken);

  /// <summary>Asynchronously reads a sequence of bytes from the current Brotli stream, writes them to a byte memory range, advances the position within the Brotli stream by the number of bytes read, and monitors cancellation requests.</summary>
  /// <param name="buffer">The region of memory to write the data into.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous read operation, which wraps the total number of bytes read into the buffer. The result value can be less than the number of bytes allocated in the buffer if that many bytes are not currently available, or it can be 0 (zero) if the end of the Brotli stream has been reached.</returns>
  public ValueTask<int> ReadAsync(Memory<byte> buffer, CancellationToken cancellationToken = default);

  /// <summary>Reads a byte from the stream and advances the position within the stream by one byte, or returns -1 if at the end of the stream.</summary>
  /// <exception cref="T:System.InvalidOperationException">Cannot perform read operations on a `System.IO.Compression.BrotliStream` constructed with `System.IO.Compression.CompressionMode.Compress`. -or- `System.IO.Compression.BrotliStream.BaseStream` returned more bytes than requested in read.</exception>
  /// <returns>The unsigned byte cast to an `System.Int32`, or -1 if at the end of the stream.</returns>
  public int ReadByte();

  /// <summary>This property is not supported and always throws a `System.NotSupportedException`.</summary>
  /// <param name="offset">The location in the stream.</param>
  /// <param name="origin">One of the `System.IO.SeekOrigin` values.</param>
  /// <exception cref="T:System.NotSupportedException">This property is not supported on this stream.</exception>
  /// <returns>A long value.</returns>
  public long Seek(long offset, SeekOrigin origin);

  /// <summary>This property is not supported and always throws a `System.NotSupportedException`.</summary>
  /// <param name="value">The length of the stream.</param>
  public void SetLength(long value);

  /// <summary>Writes compressed bytes to the underlying stream from the specified byte array.</summary>
  /// <param name="buffer">The buffer containing the data to compress.</param>
  /// <param name="offset">The byte offset in `buffer` from which the bytes will be read.</param>
  /// <param name="count">The maximum number of bytes to write.</param>
  /// <exception cref="T:System.ObjectDisposedException">The write operation cannot be performed because the stream is closed.</exception>
  public void Write(byte[] buffer, int offset, int count);

  /// <summary>Writes a sequence of bytes to the current Brotli stream from a read-only byte span and advances the current position within this Brotli stream by the number of bytes written.</summary>
  /// <param name="buffer">A region of memory. This method copies the contents of this region to the current Brotli stream.</param>
  public void Write(ReadOnlySpan<byte> buffer);

  /// <summary>Asynchronously writes compressed bytes to the underlying Brotli stream from the specified byte array.</summary>
  /// <param name="buffer">The buffer that contains the data to compress.</param>
  /// <param name="offset">The zero-based byte offset in `buffer` from which to begin copying bytes to the Brotli stream.</param>
  /// <param name="count">The maximum number of bytes to write.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteAsync(byte[] buffer, int offset, int count, CancellationToken cancellationToken);

  /// <summary>Asynchronously writes compressed bytes to the underlying Brotli stream from the specified byte memory range.</summary>
  /// <param name="buffer">The memory region to write data from.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public ValueTask WriteAsync(ReadOnlyMemory<byte> buffer, CancellationToken cancellationToken = default);

  /// <summary>Writes a byte to the current position in the stream and advances the position within the stream by one byte.</summary>
  /// <param name="value">The byte to write to the stream.</param>
  /// <exception cref="T:System.InvalidOperationException">Cannot perform write operations on a `System.IO.Compression.BrotliStream` constructed with `System.IO.Compression.CompressionMode.Decompress`. -or- The encoder ran into invalid data.</exception>
  public void WriteByte(byte value);
}
