using System.Net.Quic;

/// <summary>Represents a QUIC stream. `System.Net.Quic.QuicStream` can be `System.Net.Quic.QuicStreamType.Unidirectional`, that is, write-only for the opening side, or `System.Net.Quic.QuicStreamType.Bidirectional`, which allows both sides to write.</summary>
public class QuicStream : Stream {

  /// <summary>Read `QuicStream.DefaultPriority` as a `byte` value.</summary>
  public const byte DefaultPriority;

  /// <summary>Gets a value indicating whether the `System.Net.Quic.QuicStream` supports reading.</summary>
  /// <returns>`true` if the stream supports reading; otherwise, `false`.</returns>
  public bool CanRead { get; }

  /// <summary>Gets a value indicating whether the `System.Net.Quic.QuicStream` supports seeking.</summary>
  /// <returns>`true` if the stream supports seeking; otherwise, `false`.</returns>
  public bool CanSeek { get; }

  /// <summary>Gets a value that indicates whether the `System.Net.Quic.QuicStream` can timeout.</summary>
  /// <returns>`true` if the current stream can time out; otherwise, `false`.</returns>
  public bool CanTimeout { get; }

  /// <summary>Gets a value indicating whether the `System.Net.Quic.QuicStream` supports writing.</summary>
  /// <returns>`true` if the stream supports writing; otherwise, `false`.</returns>
  public bool CanWrite { get; }

  /// <summary>Gets the stream ID.</summary>
  public long Id { get; }

  /// <summary>Gets the length of the data available on the stream. This property is not currently supported and always throws a `System.NotSupportedException`.</summary>
  /// <exception cref="T:System.NotSupportedException">In all cases.</exception>
  /// <returns>A long value representing the length of the stream in bytes.</returns>
  public long Length { get; }

  /// <summary>Gets or sets the position within the current stream. This property is not currently supported and always throws a `System.NotSupportedException`.</summary>
  /// <exception cref="T:System.NotSupportedException">In all cases.</exception>
  /// <returns>The current position within the stream.</returns>
  public long Position { get; set; }

  /// <summary>Access the `byte` property `QuicStream.Priority`.</summary>
  public byte Priority { get; set; }

  /// <summary>Gets a `System.Threading.Tasks.Task` that will complete once the reading side has been closed.</summary>
  public Task ReadsClosed { get; }

  /// <summary>Gets or sets a value, in milliseconds, that determines how long the stream will attempt to read before timing out.</summary>
  /// <returns>A value, in milliseconds, that determines how long the stream will attempt to read before timing out.</returns>
  public int ReadTimeout { get; set; }

  /// <summary>Gets the stream type.</summary>
  public QuicStreamType Type { get; }

  /// <summary>Gets a `System.Threading.Tasks.Task` that will complete when the writing side has been closed.</summary>
  public Task WritesClosed { get; }

  /// <summary>Gets or sets a value, in milliseconds, that determines how long the stream will attempt to write before timing out.</summary>
  /// <returns>The number of milliseconds that the stream will spend attempting to write before timing out.</returns>
  public int WriteTimeout { get; set; }

  /// <summary>Aborts either the `System.Net.Quic.QuicAbortDirection.Read`, `System.Net.Quic.QuicAbortDirection.Write`, or `System.Net.Quic.QuicAbortDirection.Both` sides of the stream.</summary>
  /// <param name="abortDirection">The direction of the stream to abort.</param>
  /// <param name="errorCode">The error code with which to abort the stream. This value is application-protocol (which is the layer above QUIC) dependent.</param>
  public void Abort(QuicAbortDirection abortDirection, long errorCode);

  /// <summary>Begins an asynchronous read operation. (Consider using `System.IO.Stream.ReadAsync(System.Byte[],System.Int32,System.Int32)` instead.)</summary>
  /// <param name="buffer">The buffer to read the data into.</param>
  /// <param name="offset">The byte offset in `buffer` at which to begin writing data read from the stream.</param>
  /// <param name="count">The maximum number of bytes to read.</param>
  /// <param name="callback">An optional asynchronous callback, to be called when the read is complete.</param>
  /// <param name="state">A user-provided object that distinguishes this particular asynchronous read request from other requests.</param>
  /// <returns>An `System.IAsyncResult` that represents the asynchronous read, which could still be pending.</returns>
  public IAsyncResult BeginRead(byte[] buffer, int offset, int count, AsyncCallback callback, object state);

  /// <summary>Begins an asynchronous write operation. (Consider using `System.IO.Stream.WriteAsync(System.Byte[],System.Int32,System.Int32)` instead.)</summary>
  /// <param name="buffer">The buffer to write data from.</param>
  /// <param name="offset">The byte offset in `buffer` from which to begin writing.</param>
  /// <param name="count">The maximum number of bytes to write.</param>
  /// <param name="callback">An optional asynchronous callback, to be called when the write is complete.</param>
  /// <param name="state">A user-provided object that distinguishes this particular asynchronous write request from other requests.</param>
  /// <returns>An `IAsyncResult` that represents the asynchronous write, which could still be pending.</returns>
  public IAsyncResult BeginWrite(byte[] buffer, int offset, int count, AsyncCallback callback, object state);

  /// <summary>Gracefully completes the writing side of the stream.</summary>
  public void CompleteWrites();

  /// <summary>If the read side is not fully consumed, that is, `System.Net.Quic.QuicStream.ReadsClosed` is not completed or `System.Net.Quic.QuicStream.ReadAsync(System.Memory{System.Byte},System.Threading.CancellationToken)` hasn't returned `0`, aborts the read side with provided `System.Net.Quic.QuicConnectionOptions.DefaultStreamErrorCode`. If the write side hasn't been closed, closes it gracefully as if `System.Net.Quic.QuicStream.CompleteWrites` was called. Finally, all resources associated with the stream will be released.</summary>
  /// <returns>A task that represents the asynchronous dispose operation.</returns>
  public ValueTask DisposeAsync();

  /// <summary>Waits for the pending asynchronous read to complete. (Consider using `System.IO.Stream.ReadAsync(System.Byte[],System.Int32,System.Int32)` instead.)</summary>
  /// <param name="asyncResult">The reference to the pending asynchronous request to finish.</param>
  /// <returns>The number of bytes read from the stream, between zero (0) and the number of bytes requested.</returns>
  public int EndRead(IAsyncResult asyncResult);

  /// <summary>Ends an asynchronous write operation. (Consider using `System.IO.Stream.WriteAsync(System.Byte[],System.Int32,System.Int32)` instead.)</summary>
  /// <param name="asyncResult">A reference to the outstanding asynchronous I/O request.</param>
  public void EndWrite(IAsyncResult asyncResult);

  /// <summary>When overridden in a derived class, clears all buffers for this stream and causes any buffered data to be written to the underlying device.</summary>
  public void Flush();

  /// <summary>Asynchronously clears all buffers for this stream, causes any buffered data to be written to the underlying device, and monitors cancellation requests.</summary>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous flush operation.</returns>
  public Task FlushAsync(CancellationToken cancellationToken = default);

  /// <summary>When overridden in a derived class, reads a sequence of bytes from the current stream and advances the position within the stream by the number of bytes read.</summary>
  /// <param name="buffer">An array of bytes. When this method returns, the buffer contains the specified byte array with the values between `offset` and (`offset` + `count` - 1) replaced by the bytes read from the current source.</param>
  /// <param name="offset">The zero-based byte offset in `buffer` at which to begin storing the data read from the current stream.</param>
  /// <param name="count">The maximum number of bytes to be read from the current stream.</param>
  /// <returns>The total number of bytes read into the buffer. This can be less than the number of bytes requested if that many bytes are not currently available, or zero (0) if `count` is 0 or the end of the stream has been reached.</returns>
  public int Read(byte[] buffer, int offset, int count);

  /// <summary>When overridden in a derived class, reads a sequence of bytes from the current stream and advances the position within the stream by the number of bytes read.</summary>
  /// <param name="buffer">A region of memory. When this method returns, the contents of this region are replaced by the bytes read from the current source.</param>
  /// <returns>The total number of bytes read into the buffer. This can be less than the size of the buffer if that many bytes are not currently available, or zero (0) if the buffer's length is zero or the end of the stream has been reached.</returns>
  public int Read(Span<byte> buffer);

  /// <summary>Asynchronously reads a sequence of bytes from the current stream, advances the position within the stream by the number of bytes read, and monitors cancellation requests.</summary>
  /// <param name="buffer">The buffer to write the data into.</param>
  /// <param name="offset">The byte offset in `buffer` at which to begin writing data from the stream.</param>
  /// <param name="count">The maximum number of bytes to read.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous read operation.</returns>
  public Task<int> ReadAsync(byte[] buffer, int offset, int count, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously reads a sequence of bytes from the current stream, advances the position within the stream by the number of bytes read, and monitors cancellation requests.</summary>
  /// <param name="buffer">The region of memory to write the data into.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous read operation.</returns>
  public ValueTask<int> ReadAsync(Memory<byte> buffer, CancellationToken cancellationToken = default);

  /// <summary>Reads a byte from the stream and advances the position within the stream by one byte, or returns -1 if at the end of the stream.</summary>
  /// <returns>The unsigned byte cast to an `System.Int32`, or -1 if at the end of the stream.</returns>
  public int ReadByte();

  /// <summary>Sets the current position of the stream to the given value. This method is not currently supported and always throws a `System.NotSupportedException`.</summary>
  /// <param name="offset">A byte offset relative to the `origin` parameter.</param>
  /// <param name="origin">A value of type `System.IO.SeekOrigin` indicating the reference point used to obtain the new position.</param>
  /// <exception cref="T:System.NotSupportedException">In all cases.</exception>
  /// <returns>The new position within the current stream.</returns>
  public long Seek(long offset, SeekOrigin origin);

  /// <summary>Sets the length of the stream. This method is not currently supported and always throws a `System.NotSupportedException`.</summary>
  /// <param name="value">The desired length of the current stream in bytes.</param>
  /// <exception cref="T:System.NotSupportedException">In all cases.</exception>
  public void SetLength(long value);

  /// <summary>Returns a string that represents the current object.</summary>
  /// <returns>A string that represents the current object.</returns>
  public string ToString();

  /// <summary>When overridden in a derived class, writes a sequence of bytes to the current stream and advances the current position within this stream by the number of bytes written.</summary>
  /// <param name="buffer">An array of bytes. This method copies `count` bytes from `buffer` to the current stream.</param>
  /// <param name="offset">The zero-based byte offset in `buffer` at which to begin copying bytes to the current stream.</param>
  /// <param name="count">The number of bytes to be written to the current stream.</param>
  public void Write(byte[] buffer, int offset, int count);

  /// <summary>When overridden in a derived class, writes a sequence of bytes to the current stream and advances the current position within this stream by the number of bytes written.</summary>
  /// <param name="buffer">A region of memory. This method copies the contents of this region to the current stream.</param>
  public void Write(ReadOnlySpan<byte> buffer);

  /// <summary>Asynchronously writes a sequence of bytes to the current stream, advances the current position within this stream by the number of bytes written, and monitors cancellation requests.</summary>
  /// <param name="buffer">The buffer to write data from.</param>
  /// <param name="offset">The zero-based byte offset in `buffer` from which to begin copying bytes to the stream.</param>
  /// <param name="count">The maximum number of bytes to write.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteAsync(byte[] buffer, int offset, int count, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously writes a sequence of bytes to the current stream, advances the current position within this stream by the number of bytes written, and monitors cancellation requests.</summary>
  /// <param name="buffer">The region of memory to write data from.</param>
  /// <param name="completeWrites">`true` to notify the peer about gracefully closing the write side, that is, to send the FIN flag with the data; otherwise, `false`.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public ValueTask WriteAsync(ReadOnlyMemory<byte> buffer, bool completeWrites, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously writes a sequence of bytes to the current stream, advances the current position within this stream by the number of bytes written, and monitors cancellation requests.</summary>
  /// <param name="buffer">The region of memory to write data from.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public ValueTask WriteAsync(ReadOnlyMemory<byte> buffer, CancellationToken cancellationToken = default);

  /// <summary>Writes a byte to the current position in the stream and advances the position within the stream by one byte.</summary>
  /// <param name="value">The byte to write to the stream.</param>
  public void WriteByte(byte value);
}
