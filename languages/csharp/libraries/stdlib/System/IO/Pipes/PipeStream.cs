using System.IO.Pipes;

/// <summary>Exposes a `System.IO.Stream` object around a pipe, which supports both anonymous and named pipes.</summary>
public class PipeStream : Stream {

  /// <summary>Gets a value indicating whether the current stream supports read operations.</summary>
  /// <returns>`true` if the stream supports read operations; otherwise, `false`.</returns>
  public bool CanRead { get; }

  /// <summary>Gets a value indicating whether the current stream supports seek operations.</summary>
  /// <returns>`false` in all cases.</returns>
  public bool CanSeek { get; }

  /// <summary>Gets a value indicating whether the current stream supports write operations.</summary>
  /// <returns>`true` if the stream supports write operations; otherwise, `false`.</returns>
  public bool CanWrite { get; }

  /// <summary>Gets the size, in bytes, of the inbound buffer for a pipe.</summary>
  /// <exception cref="T:System.NotSupportedException">The stream is unreadable.</exception>
  /// <exception cref="T:System.InvalidOperationException">The pipe is waiting to connect.</exception>
  /// <exception cref="T:System.IO.IOException">The pipe is broken or another I/O error occurred.</exception>
  /// <returns>An integer value that represents the inbound buffer size, in bytes.</returns>
  public int InBufferSize { get; }

  /// <summary>Gets a value indicating whether a `System.IO.Pipes.PipeStream` object was opened asynchronously or synchronously.</summary>
  /// <returns>`true` if the `System.IO.Pipes.PipeStream` object was opened asynchronously; otherwise, `false`.</returns>
  public bool IsAsync { get; }

  /// <summary>Gets or sets a value indicating whether a `System.IO.Pipes.PipeStream` object is connected.</summary>
  /// <returns>`true` if the `System.IO.Pipes.PipeStream` object is connected; otherwise, `false`.</returns>
  public bool IsConnected { get; }

  /// <summary>Gets a value indicating whether there is more data in the message returned from the most recent read operation.</summary>
  /// <exception cref="T:System.InvalidOperationException">The pipe is not connected. -or- The pipe handle has not been set. -or- The pipe's `System.IO.Pipes.PipeStream.ReadMode` property value is not `System.IO.Pipes.PipeTransmissionMode.Message`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The pipe is closed.</exception>
  /// <returns>`true` if there are no more characters to read in the message; otherwise, `false`.</returns>
  public bool IsMessageComplete { get; }

  /// <summary>Gets the length of a stream, in bytes.</summary>
  /// <exception cref="T:System.NotSupportedException">Always thrown.</exception>
  /// <returns>0 in all cases.</returns>
  public long Length { get; }

  /// <summary>Gets the size, in bytes, of the outbound buffer for a pipe.</summary>
  /// <exception cref="T:System.NotSupportedException">The stream is unwriteable.</exception>
  /// <exception cref="T:System.InvalidOperationException">The pipe is waiting to connect.</exception>
  /// <exception cref="T:System.IO.IOException">The pipe is broken or another I/O error occurred.</exception>
  /// <returns>The outbound buffer size, in bytes.</returns>
  public int OutBufferSize { get; }

  /// <summary>Gets or sets the current position of the current stream.</summary>
  /// <exception cref="T:System.NotSupportedException">Always thrown.</exception>
  /// <returns>0 in all cases.</returns>
  public long Position { get; set; }

  /// <summary>Gets or sets the reading mode for a `System.IO.Pipes.PipeStream` object.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The supplied value is not a valid `System.IO.Pipes.PipeTransmissionMode` value.</exception>
  /// <exception cref="T:System.NotSupportedException">The supplied value is not a supported `System.IO.Pipes.PipeTransmissionMode` value for this pipe stream.</exception>
  /// <exception cref="T:System.InvalidOperationException">The handle has not been set. -or- The pipe is waiting to connect with a named client.</exception>
  /// <exception cref="T:System.IO.IOException">The pipe is broken or an I/O error occurred with a named client.</exception>
  /// <returns>One of the `System.IO.Pipes.PipeTransmissionMode` values that indicates how the `System.IO.Pipes.PipeStream` object reads from the pipe.</returns>
  public PipeTransmissionMode ReadMode { get; set; }

  /// <summary>Gets the safe handle for the local end of the pipe that the current `System.IO.Pipes.PipeStream` object encapsulates.</summary>
  /// <exception cref="T:System.InvalidOperationException">The pipe handle has not been set.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The pipe is closed.</exception>
  /// <returns>A `Microsoft.Win32.SafeHandles.SafePipeHandle` object for the pipe that is encapsulated by the current `System.IO.Pipes.PipeStream` object.</returns>
  public SafePipeHandle SafePipeHandle { get; }

  /// <summary>Gets the pipe transmission mode supported by the current pipe.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The pipe is closed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The handle has not been set. -or- The pipe is waiting to connect in an anonymous client/server operation or with a named client.</exception>
  /// <exception cref="T:System.IO.IOException">The pipe is broken or another I/O error occurred.</exception>
  /// <returns>One of the `System.IO.Pipes.PipeTransmissionMode` values that indicates the transmission mode supported by the current pipe.</returns>
  public PipeTransmissionMode TransmissionMode { get; }

  /// <summary>Begins an asynchronous read operation.</summary>
  /// <param name="buffer">The buffer to read data into.</param>
  /// <param name="offset">The byte offset in `buffer` at which to begin reading.</param>
  /// <param name="count">The maximum number of bytes to read.</param>
  /// <param name="callback">The method to call when the asynchronous read operation is completed.</param>
  /// <param name="state">A user-provided object that distinguishes this particular asynchronous read request from other requests.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is less than 0. -or- `count` is less than 0.</exception>
  /// <exception cref="T:System.ArgumentException">`count` is greater than the number of bytes available in `buffer`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The pipe is closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The pipe does not support read operations.</exception>
  /// <exception cref="T:System.InvalidOperationException">The pipe is disconnected, waiting to connect, or the handle has not been set.</exception>
  /// <exception cref="T:System.IO.IOException">The pipe is broken or another I/O error occurred.</exception>
  /// <returns>An `System.IAsyncResult` object that references the asynchronous read.</returns>
  public IAsyncResult BeginRead(byte[] buffer, int offset, int count, AsyncCallback callback, object state);

  /// <summary>Begins an asynchronous write operation.</summary>
  /// <param name="buffer">The buffer that contains the data to write to the current stream.</param>
  /// <param name="offset">The zero-based byte offset in `buffer` at which to begin copying bytes to the current stream.</param>
  /// <param name="count">The maximum number of bytes to write.</param>
  /// <param name="callback">The method to call when the asynchronous write operation is completed.</param>
  /// <param name="state">A user-provided object that distinguishes this particular asynchronous write request from other requests.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is less than 0. -or- `count` is less than 0.</exception>
  /// <exception cref="T:System.ArgumentException">`count` is greater than the number of bytes available in `buffer`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The pipe is closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The pipe does not support write operations.</exception>
  /// <exception cref="T:System.InvalidOperationException">The pipe is disconnected, waiting to connect, or the handle has not been set.</exception>
  /// <exception cref="T:System.IO.IOException">The pipe is broken or another I/O error occurred.</exception>
  /// <returns>An `System.IAsyncResult` object that references the asynchronous write operation.</returns>
  public IAsyncResult BeginWrite(byte[] buffer, int offset, int count, AsyncCallback callback, object state);

  /// <summary>Ends a pending asynchronous read request.</summary>
  /// <param name="asyncResult">The reference to the pending asynchronous request.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`asyncResult` did not originate from a `System.IO.Pipes.PipeStream.BeginRead(System.Byte[],System.Int32,System.Int32,System.AsyncCallback,System.Object)` method on the current stream.</exception>
  /// <exception cref="T:System.IO.IOException">The stream is closed or an internal error has occurred.</exception>
  /// <returns>The number of bytes that were read. A return value of 0 indicates the end of the stream (the pipe has been closed).</returns>
  public int EndRead(IAsyncResult asyncResult);

  /// <summary>Ends a pending asynchronous write request.</summary>
  /// <param name="asyncResult">The reference to the pending asynchronous request.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`asyncResult` did not originate from a `System.IO.Pipes.PipeStream.BeginWrite(System.Byte[],System.Int32,System.Int32,System.AsyncCallback,System.Object)` method on the current stream.</exception>
  /// <exception cref="T:System.IO.IOException">The stream is closed or an internal error has occurred.</exception>
  public void EndWrite(IAsyncResult asyncResult);

  /// <summary>Clears the buffer for the current stream and causes any buffered data to be written to the underlying device.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The pipe is closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The pipe does not support write operations.</exception>
  /// <exception cref="T:System.IO.IOException">The pipe is broken or another I/O error occurred.</exception>
  public void Flush();

  /// <summary>Asynchronously clears the buffer for the current stream and causes any buffered data to be written to the underlying device.</summary>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represent the asynchronous flush operation.</returns>
  public Task FlushAsync(CancellationToken cancellationToken);

  /// <summary>Reads a block of bytes from a stream and writes the data to a specified buffer starting at a specified position for a specified length.</summary>
  /// <param name="buffer">When this method returns, contains the specified byte array with the values between `offset` and (`offset` + `count` - 1) replaced by the bytes read from the current source.</param>
  /// <param name="offset">The byte offset in the `buffer` array at which the bytes that are read will be placed.</param>
  /// <param name="count">The maximum number of bytes to read.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is less than 0. -or- `count` is less than 0.</exception>
  /// <exception cref="T:System.ArgumentException">`count` is greater than the number of bytes available in `buffer`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The pipe is closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The pipe does not support read operations.</exception>
  /// <exception cref="T:System.InvalidOperationException">The pipe is disconnected, waiting to connect, or the handle has not been set.</exception>
  /// <exception cref="T:System.IO.IOException">Any I/O error occurred.</exception>
  /// <returns>The total number of bytes that are read into `buffer`. This might be less than the number of bytes requested if that number of bytes is not currently available, or 0 if the end of the stream is reached.</returns>
  public int Read(byte[] buffer, int offset, int count);

  /// <summary>Reads a sequence of bytes from the current stream, writes them to a byte array, and advances the position within the stream by the number of bytes read.</summary>
  /// <param name="buffer">A region of memory. When this method returns, the contents of this region are replaced by the bytes read from the current source.</param>
  /// <exception cref="T:System.ArgumentNullException">The number of bytes read was longer than the buffer length.</exception>
  /// <exception cref="T:System.NotSupportedException">The stream does not support reading.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Cannot access a closed pipe.</exception>
  /// <exception cref="T:System.InvalidOperationException">The pipe hasn't been connected yet. -or- The pipe is in a disconnected state. -or- The pipe handle has not been set. (Did your `System.IO.Pipes.PipeStream` implementation call `System.IO.Pipes.PipeStream.InitializeHandle(Microsoft.Win32.SafeHandles.SafePipeHandle,System.Boolean,System.Boolean)`?</exception>
  /// <returns>The total number of bytes read into the `buffer`. This can be less than the number of bytes allocated in `buffer` if that many bytes are not currently available, or zero (0) if the end of the stream has been reached.</returns>
  public int Read(Span<byte> buffer);

  /// <summary>Asynchronously reads a sequence of bytes from the current stream to a byte array starting at a specified position for a specified number of bytes, advances the position within the stream by the number of bytes read, and monitors cancellation requests.</summary>
  /// <param name="buffer">The buffer to write the data into.</param>
  /// <param name="offset">The byte offset in `buffer` at which to begin writing data from the stream.</param>
  /// <param name="count">The maximum number of bytes to read.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.NotSupportedException">The stream does not support reading.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Cannot access a closed pipe.</exception>
  /// <exception cref="T:System.InvalidOperationException">The pipe hasn't been connected yet. -or- The pipe is in a disconnected state. -or- The pipe handle has not been set. (Did your `System.IO.Pipes.PipeStream` implementation call `System.IO.Pipes.PipeStream.InitializeHandle(Microsoft.Win32.SafeHandles.SafePipeHandle,System.Boolean,System.Boolean)`?</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous read operation. The value of its `System.Threading.Tasks.Task.Result` property contains the total number of bytes read into the buffer. The result value can be less than the number of bytes requested if the number of bytes currently available is less than the requested number, or it can be 0 (zero) if the end of the stream has been reached.</returns>
  public Task<int> ReadAsync(byte[] buffer, int offset, int count, CancellationToken cancellationToken);

  /// <summary>Asynchronously reads a sequence of bytes from the current stream, writes them to a byte memory range, advances the position within the stream by the number of bytes read, and monitors cancellation requests.</summary>
  /// <param name="buffer">The region of memory to write the data into.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.NotSupportedException">The stream does not support reading.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Cannot access a closed pipe.</exception>
  /// <exception cref="T:System.InvalidOperationException">The pipe hasn't been connected yet. -or- The pipe is in a disconnected state. -or- The pipe handle has not been set. (Did your `System.IO.Pipes.PipeStream` implementation call `System.IO.Pipes.PipeStream.InitializeHandle(Microsoft.Win32.SafeHandles.SafePipeHandle,System.Boolean,System.Boolean)`?</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous read operation. The value of its `System.Threading.Tasks.ValueTask.Result` property contains the total number of bytes read into the buffer. The result value can be less than the number of bytes allocated in the buffer if that many bytes are not currently available, or it can be 0 (zero) if the end of the stream has been reached.</returns>
  public ValueTask<int> ReadAsync(Memory<byte> buffer, CancellationToken cancellationToken = default);

  /// <summary>Reads a byte from a pipe.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The pipe is closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The pipe does not support read operations.</exception>
  /// <exception cref="T:System.InvalidOperationException">The pipe is disconnected, waiting to connect, or the handle has not been set.</exception>
  /// <exception cref="T:System.IO.IOException">Any I/O error occurred.</exception>
  /// <returns>The byte, cast to `System.Int32`, or -1 indicates the end of the stream (the pipe has been closed).</returns>
  public int ReadByte();

  /// <summary>Sets the current position of the current stream to the specified value.</summary>
  /// <param name="offset">The point, relative to `origin`, to begin seeking from.</param>
  /// <param name="origin">Specifies the beginning, the end, or the current position as a reference point for `offset`, using a value of type `System.IO.SeekOrigin`.</param>
  /// <returns>The new position in the stream.</returns>
  public long Seek(long offset, SeekOrigin origin);

  /// <summary>Sets the length of the current stream to the specified value.</summary>
  /// <param name="value">The new length of the stream.</param>
  public void SetLength(long value);

  /// <summary>Waits for the other end of the pipe to read all sent bytes.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The pipe is closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The pipe does not support write operations.</exception>
  /// <exception cref="T:System.IO.IOException">The pipe is broken or another I/O error occurred.</exception>
  public void WaitForPipeDrain();

  /// <summary>Writes a block of bytes to the current stream using data from a buffer.</summary>
  /// <param name="buffer">The buffer that contains data to write to the pipe.</param>
  /// <param name="offset">The zero-based byte offset in `buffer` at which to begin copying bytes to the current stream.</param>
  /// <param name="count">The maximum number of bytes to write to the current stream.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is less than 0. -or- `count` is less than 0.</exception>
  /// <exception cref="T:System.ArgumentException">`count` is greater than the number of bytes available in `buffer`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The pipe is closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The pipe does not support write operations.</exception>
  /// <exception cref="T:System.IO.IOException">The pipe is broken or another I/O error occurred.</exception>
  public void Write(byte[] buffer, int offset, int count);

  /// <summary>Writes a sequence of bytes to the current stream and advances the current position within this stream by the number of bytes written.</summary>
  /// <param name="buffer">A region of memory. This method copies the contents of this region to the current stream.</param>
  /// <exception cref="T:System.NotSupportedException">The stream does not support writing.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Cannot access a closed pipe.</exception>
  /// <exception cref="T:System.IO.IOException">The pipe is broken.</exception>
  /// <exception cref="T:System.InvalidOperationException">The pipe hasn't been connected yet. -or- The pipe is in a disconnected state. -or- The pipe handle has not been set. (Did your `System.IO.Pipes.PipeStream` implementation call `System.IO.Pipes.PipeStream.InitializeHandle(Microsoft.Win32.SafeHandles.SafePipeHandle,System.Boolean,System.Boolean)`?</exception>
  public void Write(ReadOnlySpan<byte> buffer);

  /// <summary>Asynchronously writes a specified number of bytes from a byte array starting at a specified position, advances the current position within this stream by the number of bytes written, and monitors cancellation requests.</summary>
  /// <param name="buffer">The buffer to write data from.</param>
  /// <param name="offset">The zero-based byte offset in `buffer` from which to begin copying bytes to the stream.</param>
  /// <param name="count">The maximum number of bytes to write.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `offset` is negative. -or- The `count` is negative.</exception>
  /// <exception cref="T:System.ArgumentException">`buffer`.Length - `offset` is less than `count`.</exception>
  /// <exception cref="T:System.NotSupportedException">Stream does not support writing.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Cannot access a closed pipe.</exception>
  /// <exception cref="T:System.IO.IOException">The pipe is broken.</exception>
  /// <exception cref="T:System.InvalidOperationException">The pipe hasn't been connected yet. -or- The pipe is in a disconnected state. -or- The pipe handle has not been set. (Did your `System.IO.Pipes.PipeStream` implementation call `System.IO.Pipes.PipeStream.InitializeHandle(Microsoft.Win32.SafeHandles.SafePipeHandle,System.Boolean,System.Boolean)`?</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteAsync(byte[] buffer, int offset, int count, CancellationToken cancellationToken);

  /// <summary>Asynchronously writes a sequence of bytes to the current stream, advances the current position within this stream by the number of bytes written, and monitors cancellation requests.</summary>
  /// <param name="buffer">The region of memory to write data from.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.NotSupportedException">Stream does not support writing.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Cannot access a closed pipe.</exception>
  /// <exception cref="T:System.IO.IOException">The pipe is broken.</exception>
  /// <exception cref="T:System.InvalidOperationException">The pipe hasn't been connected yet. -or- The pipe is in a disconnected state. -or- The pipe handle has not been set. (Did your `System.IO.Pipes.PipeStream` implementation call `System.IO.Pipes.PipeStream.InitializeHandle(Microsoft.Win32.SafeHandles.SafePipeHandle,System.Boolean,System.Boolean)`?</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public ValueTask WriteAsync(ReadOnlyMemory<byte> buffer, CancellationToken cancellationToken = default);

  /// <summary>Writes a byte to the current stream.</summary>
  /// <param name="value">The byte to write to the stream.</param>
  /// <exception cref="T:System.ObjectDisposedException">The pipe is closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The pipe does not support write operations.</exception>
  /// <exception cref="T:System.InvalidOperationException">The pipe is disconnected, waiting to connect, or the handle has not been set.</exception>
  /// <exception cref="T:System.IO.IOException">The pipe is broken or another I/O error occurred.</exception>
  public void WriteByte(byte value);
}
