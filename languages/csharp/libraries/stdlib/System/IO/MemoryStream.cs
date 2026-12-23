using System.IO;

/// <summary>Creates a stream whose backing store is memory.</summary>
public class MemoryStream : Stream {

  /// <summary>Gets a value indicating whether the current stream supports reading.</summary>
  /// <returns>`true` if the stream is open.</returns>
  public bool CanRead { get; }

  /// <summary>Gets a value indicating whether the current stream supports seeking.</summary>
  /// <returns>`true` if the stream is open.</returns>
  public bool CanSeek { get; }

  /// <summary>Gets a value indicating whether the current stream supports writing.</summary>
  /// <returns>`true` if the stream supports writing; otherwise, `false`.</returns>
  public bool CanWrite { get; }

  /// <summary>Gets or sets the number of bytes allocated for this stream.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">A capacity is set that is negative or less than the current length of the stream.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current stream is closed.</exception>
  /// <exception cref="T:System.NotSupportedException">`set` is invoked on a stream whose capacity cannot be modified.</exception>
  /// <returns>The length of the usable portion of the buffer for the stream.</returns>
  public int Capacity { get; set; }

  /// <summary>Gets the length of the stream in bytes.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <returns>The length of the stream in bytes.</returns>
  public long Length { get; }

  /// <summary>Gets or sets the current position within the stream.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The position is set to a negative value or a value greater than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <returns>The current position within the stream.</returns>
  public long Position { get; set; }

  /// <summary>Initializes a new instance of the `System.IO.MemoryStream` class with an expandable capacity initialized to zero.</summary>
  public MemoryStream();

  /// <summary>Initializes a new non-resizable instance of the `System.IO.MemoryStream` class based on the specified byte array.</summary>
  /// <param name="buffer">The array of unsigned bytes from which to create the current stream.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  public MemoryStream(byte[] buffer);

  /// <summary>Initializes a new non-resizable instance of the `System.IO.MemoryStream` class based on the specified byte array with the `System.IO.MemoryStream.CanWrite` property set as specified.</summary>
  /// <param name="buffer">The array of unsigned bytes from which to create this stream.</param>
  /// <param name="writable">The setting of the `System.IO.MemoryStream.CanWrite` property, which determines whether the stream supports writing.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  public MemoryStream(byte[] buffer, bool writable);

  /// <summary>Initializes a new non-resizable instance of the `System.IO.MemoryStream` class based on the specified region (index) of a byte array.</summary>
  /// <param name="buffer">The array of unsigned bytes from which to create this stream.</param>
  /// <param name="index">The index into `buffer` at which the stream begins.</param>
  /// <param name="count">The length of the stream in bytes.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">The buffer length minus `index` is less than `count`.</exception>
  public MemoryStream(byte[] buffer, int index, int count);

  /// <summary>Initializes a new non-resizable instance of the `System.IO.MemoryStream` class based on the specified region of a byte array, with the `System.IO.MemoryStream.CanWrite` property set as specified.</summary>
  /// <param name="buffer">The array of unsigned bytes from which to create this stream.</param>
  /// <param name="index">The index in `buffer` at which the stream begins.</param>
  /// <param name="count">The length of the stream in bytes.</param>
  /// <param name="writable">The setting of the `System.IO.MemoryStream.CanWrite` property, which determines whether the stream supports writing.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` are negative.</exception>
  /// <exception cref="T:System.ArgumentException">The buffer length minus `index` is less than `count`.</exception>
  public MemoryStream(byte[] buffer, int index, int count, bool writable);

  /// <summary>Initializes a new instance of the `System.IO.MemoryStream` class based on the specified region of a byte array, with the `System.IO.MemoryStream.CanWrite` property set as specified, and the ability to call `System.IO.MemoryStream.GetBuffer` set as specified.</summary>
  /// <param name="buffer">The array of unsigned bytes from which to create this stream.</param>
  /// <param name="index">The index into `buffer` at which the stream begins.</param>
  /// <param name="count">The length of the stream in bytes.</param>
  /// <param name="writable">The setting of the `System.IO.MemoryStream.CanWrite` property, which determines whether the stream supports writing.</param>
  /// <param name="publiclyVisible">`true` to enable `System.IO.MemoryStream.GetBuffer`, which returns the unsigned byte array from which the stream was created; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is negative.</exception>
  /// <exception cref="T:System.ArgumentException">The buffer length minus `index` is less than `count`.</exception>
  public MemoryStream(byte[] buffer, int index, int count, bool writable, bool publiclyVisible);

  /// <summary>Initializes a new instance of the `System.IO.MemoryStream` class with an expandable capacity initialized as specified.</summary>
  /// <param name="capacity">The initial size of the internal array in bytes.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is negative.</exception>
  public MemoryStream(int capacity);

  /// <summary>Begins an asynchronous read operation. (Consider using `System.IO.MemoryStream.ReadAsync(System.Byte[],System.Int32,System.Int32,System.Threading.CancellationToken)` instead.)</summary>
  /// <param name="buffer">The buffer to read the data into.</param>
  /// <param name="offset">The byte offset in `buffer` at which to begin writing data read from the memory stream.</param>
  /// <param name="count">The maximum number of bytes to read.</param>
  /// <param name="callback">An optional asynchronous callback, to be called when the read is complete.</param>
  /// <param name="state">A user-provided object that distinguishes this particular asynchronous read request from other requests.</param>
  /// <exception cref="T:System.IO.IOException">Attempted an asynchronous read past the end of the memory stream, or a disk error occurred.</exception>
  /// <exception cref="T:System.ArgumentException">One or more of the arguments is invalid.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Methods were called after the memory stream was closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The current memory stream implementation does not support the read operation.</exception>
  /// <returns>An `System.IAsyncResult` that represents the asynchronous read, which could still be pending.</returns>
  public IAsyncResult BeginRead(byte[] buffer, int offset, int count, AsyncCallback callback, object state);

  /// <summary>Begins an asynchronous write operation. (Consider using `System.IO.MemoryStream.WriteAsync(System.Byte[],System.Int32,System.Int32,System.Threading.CancellationToken)` instead.)</summary>
  /// <param name="buffer">The buffer to write data from.</param>
  /// <param name="offset">The byte offset in `buffer` from which to begin writing.</param>
  /// <param name="count">The maximum number of bytes to write.</param>
  /// <param name="callback">An optional asynchronous callback, to be called when the write is complete.</param>
  /// <param name="state">A user-provided object that distinguishes this particular asynchronous write request from other requests.</param>
  /// <exception cref="T:System.IO.IOException">Attempted an asynchronous write past the end of the memory stream, or a disk error occurred.</exception>
  /// <exception cref="T:System.ArgumentException">One or more of the arguments is invalid.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Methods were called after the memory stream was closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The current memory stream implementation does not support the write operation.</exception>
  /// <returns>An `IAsyncResult` that represents the asynchronous write, which could still be pending.</returns>
  public IAsyncResult BeginWrite(byte[] buffer, int offset, int count, AsyncCallback callback, object state);

  /// <summary>Reads the bytes from the current memory stream and writes them to another stream, using a specified buffer size.</summary>
  /// <param name="destination">The stream to which the contents of the current memory stream will be copied.</param>
  /// <param name="bufferSize">The size of the buffer. This value must be greater than zero. The default size is 81920.</param>
  /// <exception cref="T:System.ArgumentNullException">`destination` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`bufferSize` is not a positive number.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Either the underlying memory stream or the `destination` stream is closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The underlying memory stream is unreadable. -or- The `destination` stream is unwritable.</exception>
  public void CopyTo(Stream destination, int bufferSize);

  /// <summary>Asynchronously reads all the bytes from the current stream and writes them to another stream, using a specified buffer size and cancellation token.</summary>
  /// <param name="destination">The stream to which the contents of the current stream will be copied.</param>
  /// <param name="bufferSize">The size, in bytes, of the buffer. This value must be greater than zero.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentNullException">`destination` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`bufferSize` is negative or zero.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Either the current stream or the destination stream is disposed.</exception>
  /// <exception cref="T:System.NotSupportedException">The current stream does not support reading, or the destination stream does not support writing.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous copy operation.</returns>
  public Task CopyToAsync(Stream destination, int bufferSize, CancellationToken cancellationToken);

  /// <summary>Waits for the pending asynchronous read to complete. (Consider using `System.IO.MemoryStream.ReadAsync(System.Byte[],System.Int32,System.Int32,System.Threading.CancellationToken)` instead.)</summary>
  /// <param name="asyncResult">The reference to the pending asynchronous request to finish.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">A handle to the pending read operation is not available. -or- The pending operation does not support reading.</exception>
  /// <exception cref="T:System.InvalidOperationException">`asyncResult` did not originate from a `System.IO.MemoryStream.BeginRead(System.Byte[],System.Int32,System.Int32,System.AsyncCallback,System.Object)` method on the current memory stream.</exception>
  /// <exception cref="T:System.IO.IOException">The stream is closed or an internal error has occurred.</exception>
  /// <returns>The number of bytes read from the memory stream, between zero (0) and the number of bytes you requested. Returns zero (0) only at the end of the memory stream, otherwise, it should block until at least one byte is available.</returns>
  public int EndRead(IAsyncResult asyncResult);

  /// <summary>Ends an asynchronous write operation. (Consider using `System.IO.MemoryStream.WriteAsync(System.Byte[],System.Int32,System.Int32,System.Threading.CancellationToken)` instead.)</summary>
  /// <param name="asyncResult">A reference to the outstanding asynchronous I/O request.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">A handle to the pending write operation is not available. -or- The pending operation does not support writing.</exception>
  /// <exception cref="T:System.InvalidOperationException">`asyncResult` did not originate from a `System.IO.Stream.BeginWrite(System.Byte[],System.Int32,System.Int32,System.AsyncCallback,System.Object)` method on the current stream.</exception>
  /// <exception cref="T:System.IO.IOException">The stream is closed or an internal error has occurred.</exception>
  public void EndWrite(IAsyncResult asyncResult);

  /// <summary>Overrides the `System.IO.Stream.Flush` method so that no action is performed.</summary>
  public void Flush();

  /// <summary>Asynchronously clears all buffers for this stream, and monitors cancellation requests.</summary>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ObjectDisposedException">The stream has been disposed.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous flush operation.</returns>
  public Task FlushAsync(CancellationToken cancellationToken);

  /// <summary>Returns the array of unsigned bytes from which this stream was created.</summary>
  /// <exception cref="T:System.UnauthorizedAccessException">The `MemoryStream` instance was not created with a publicly visible buffer.</exception>
  /// <returns>The byte array from which this stream was created, or the underlying array if a byte array was not provided to the `System.IO.MemoryStream` constructor during construction of the current instance.</returns>
  public byte[] GetBuffer();

  /// <summary>Reads a block of bytes from the current stream and writes the data to a buffer.</summary>
  /// <param name="buffer">When this method returns, contains the specified byte array with the values between `offset` and (`offset` + `count` - 1) replaced by the characters read from the current stream.</param>
  /// <param name="offset">The zero-based byte offset in `buffer` at which to begin storing data from the current stream.</param>
  /// <param name="count">The maximum number of bytes to read.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `count` is negative.</exception>
  /// <exception cref="T:System.ArgumentException">`offset` subtracted from the buffer length is less than `count`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current stream instance is closed.</exception>
  /// <returns>The total number of bytes written into the buffer. This can be less than the number of bytes requested if that number of bytes are not currently available, or zero if the end of the stream is reached before any bytes are read.</returns>
  public int Read(byte[] buffer, int offset, int count);

  /// <summary>Reads a sequence of bytes from the current memory stream and advances the position within the memory stream by the number of bytes read.</summary>
  /// <returns>The total number of bytes read into the buffer. This can be less than the number of bytes allocated in the buffer if that many bytes are not currently available, or zero (0) if the end of the memory stream has been reached.</returns>
  public int Read(Span<byte> buffer);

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
  /// <returns>A task that represents the asynchronous read operation. The value of the `TResult` parameter contains the total number of bytes read into the buffer. The result value can be less than the number of bytes requested if the number of bytes currently available is less than the requested number, or it can be 0 (zero) if the end of the stream has been reached.</returns>
  public Task<int> ReadAsync(byte[] buffer, int offset, int count, CancellationToken cancellationToken);

  /// <summary>Asynchronously reads a sequence of bytes from the current memory stream, writes the sequence into `destination`, advances the position within the memory stream by the number of bytes read, and monitors cancellation requests.</summary>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous read operation. The value of its `System.Threading.Tasks.ValueTask.Result` property contains the total number of bytes read into the `destination`. The result value can be less than the number of bytes allocated in `destination` if that many bytes are not currently available, or it can be 0 (zero) if the end of the memory stream has been reached.</returns>
  public ValueTask<int> ReadAsync(Memory<byte> buffer, CancellationToken cancellationToken = default);

  /// <summary>Reads a byte from the current stream.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The current stream instance is closed.</exception>
  /// <returns>The byte cast to a `System.Int32`, or -1 if the end of the stream has been reached.</returns>
  public int ReadByte();

  /// <summary>Sets the position within the current stream to the specified value.</summary>
  /// <param name="offset">The new position within the stream. This is relative to the `loc` parameter, and can be positive or negative.</param>
  /// <param name="loc">A value of type `System.IO.SeekOrigin`, which acts as the seek reference point.</param>
  /// <exception cref="T:System.IO.IOException">Seeking is attempted before the beginning of the stream.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is greater than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.ArgumentException">There is an invalid `System.IO.SeekOrigin`. -or- `offset` caused an arithmetic overflow.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current stream instance is closed.</exception>
  /// <returns>The new position within the stream, calculated by combining the initial reference point and the offset.</returns>
  public long Seek(long offset, SeekOrigin loc);

  /// <summary>Sets the length of the current stream to the specified value.</summary>
  /// <param name="value">The value at which to set the length.</param>
  /// <exception cref="T:System.NotSupportedException">The current stream is not resizable and `value` is larger than the current capacity. -or- The current stream does not support writing.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`value` is negative or is greater than the maximum length of the `System.IO.MemoryStream`, where the maximum length is (`System.Int32.MaxValue` - `origin`), and `origin` is the index into the underlying buffer at which the stream starts.</exception>
  public void SetLength(long value);

  /// <summary>Writes the stream contents to a byte array, regardless of the `System.IO.MemoryStream.Position` property.</summary>
  /// <returns>A new byte array.</returns>
  public byte[] ToArray();

  /// <summary>Returns the array of unsigned bytes from which this stream was created. The return value indicates whether the conversion succeeded.</summary>
  /// <param name="buffer">When this method returns `true`, the byte array segment from which this stream was created; when this method returns `false`, this parameter is set to `default`.</param>
  /// <returns>`true` if the buffer is exposable; otherwise, `false`.</returns>
  public bool TryGetBuffer(out ArraySegment<byte> buffer);

  /// <summary>Writes a block of bytes to the current stream using data read from a buffer.</summary>
  /// <param name="buffer">The buffer to write data from.</param>
  /// <param name="offset">The zero-based byte offset in `buffer` at which to begin copying bytes to the current stream.</param>
  /// <param name="count">The maximum number of bytes to write.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The stream does not support writing. For additional information see `System.IO.Stream.CanWrite`. -or- The current position is closer than `count` bytes to the end of the stream, and the capacity cannot be modified.</exception>
  /// <exception cref="T:System.ArgumentException">`offset` subtracted from the buffer length is less than `count`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `count` are negative.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current stream instance is closed.</exception>
  public void Write(byte[] buffer, int offset, int count);

  /// <summary>Writes the sequence of bytes contained in `source` into the current memory stream and advances the current position within this memory stream by the number of bytes written.</summary>
  public void Write(ReadOnlySpan<byte> buffer);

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

  /// <summary>Asynchronously writes the sequence of bytes contained in `source` into the current memory stream, advances the current position within this memory stream by the number of bytes written, and monitors cancellation requests.</summary>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public ValueTask WriteAsync(ReadOnlyMemory<byte> buffer, CancellationToken cancellationToken = default);

  /// <summary>Writes a byte to the current stream at the current position.</summary>
  /// <param name="value">The byte to write.</param>
  /// <exception cref="T:System.NotSupportedException">The stream does not support writing. For additional information see `System.IO.Stream.CanWrite`. -or- The current position is at the end of the stream, and the capacity cannot be modified.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current stream is closed.</exception>
  public void WriteByte(byte value);

  /// <summary>Writes the entire contents of this memory stream to another stream.</summary>
  /// <param name="stream">The stream to write this memory stream to.</param>
  /// <exception cref="T:System.ArgumentNullException">`stream` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current or target stream is closed.</exception>
  public void WriteTo(Stream stream);
}
