using System.Net.Sockets;

/// <summary>Provides the underlying stream of data for network access.</summary>
public class NetworkStream : Stream {

  /// <summary>Gets a value that indicates whether the `System.Net.Sockets.NetworkStream` supports reading.</summary>
  /// <returns>`true` if data can be read from the stream; otherwise, `false`. The default value is `true`.</returns>
  public bool CanRead { get; }

  /// <summary>Gets a value that indicates whether the stream supports seeking. This property is not currently supported. This property always returns `false`.</summary>
  /// <returns>`false` in all cases to indicate that `System.Net.Sockets.NetworkStream` cannot seek a specific location in the stream.</returns>
  public bool CanSeek { get; }

  /// <summary>Indicates whether timeout properties are usable for `System.Net.Sockets.NetworkStream`.</summary>
  /// <returns>`true` in all cases.</returns>
  public bool CanTimeout { get; }

  /// <summary>Gets a value that indicates whether the `System.Net.Sockets.NetworkStream` supports writing.</summary>
  /// <returns>`true` if data can be written to the `System.Net.Sockets.NetworkStream`; otherwise, `false`. The default value is `true`.</returns>
  public bool CanWrite { get; }

  /// <summary>Gets a value that indicates whether data is available on the `System.Net.Sockets.NetworkStream` to be immediately read.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.NetworkStream` is closed.</exception>
  /// <exception cref="T:System.IO.IOException">The underlying `System.Net.Sockets.Socket` is closed.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">Use the `System.Net.Sockets.SocketException.ErrorCode` property to obtain the specific error code and refer to the Windows Sockets version 2 API error code documentation for a detailed description of the error.</exception>
  /// <returns>`true` if data is available on the stream to be read; otherwise, `false`.</returns>
  public bool DataAvailable { get; }

  /// <summary>Gets the length of the data available on the stream. This property is not currently supported and always throws a `System.NotSupportedException`.</summary>
  /// <exception cref="T:System.NotSupportedException">Any use of this property.</exception>
  /// <returns>The length of the data available on the stream.</returns>
  public long Length { get; }

  /// <summary>Gets or sets the current position in the stream. This property is not currently supported and always throws a `System.NotSupportedException`.</summary>
  /// <exception cref="T:System.NotSupportedException">Any use of this property.</exception>
  /// <returns>The current position in the stream.</returns>
  public long Position { get; set; }

  /// <summary>Gets or sets the amount of time that a read operation blocks waiting for data.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value specified is less than or equal to zero and is not `System.Threading.Timeout.Infinite`.</exception>
  /// <returns>A `System.Int32` that specifies the amount of time, in milliseconds, that will elapse before a read operation fails. The default value, `System.Threading.Timeout.Infinite`, specifies that the read operation does not time out.</returns>
  public int ReadTimeout { get; set; }

  /// <summary>Gets the underlying `System.Net.Sockets.Socket`.</summary>
  /// <returns>A `System.Net.Sockets.Socket` that represents the underlying network connection.</returns>
  public Socket Socket { get; }

  /// <summary>Gets or sets the amount of time that a write operation blocks waiting for data.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value specified is less than or equal to zero and is not `System.Threading.Timeout.Infinite`.</exception>
  /// <returns>A `System.Int32` that specifies the amount of time, in milliseconds, that will elapse before a write operation fails. The default value, `System.Threading.Timeout.Infinite`, specifies that the write operation does not time out.</returns>
  public int WriteTimeout { get; set; }

  /// <summary>Creates a new instance of the `System.Net.Sockets.NetworkStream` class for the specified `System.Net.Sockets.Socket`.</summary>
  /// <param name="socket">The `System.Net.Sockets.Socket` that the `System.Net.Sockets.NetworkStream` will use to send and receive data.</param>
  /// <exception cref="T:System.ArgumentNullException">The `socket` parameter is `null`.</exception>
  /// <exception cref="T:System.IO.IOException">The `socket` parameter is not connected. -or- The `System.Net.Sockets.Socket.SocketType` property of the `socket` parameter is not `System.Net.Sockets.SocketType.Stream`. -or- The `socket` parameter is in a nonblocking state.</exception>
  public NetworkStream(Socket socket);

  /// <summary>Initializes a new instance of the `System.Net.Sockets.NetworkStream` class for the specified `System.Net.Sockets.Socket` with the specified `System.Net.Sockets.Socket` ownership.</summary>
  /// <param name="socket">The `System.Net.Sockets.Socket` that the `System.Net.Sockets.NetworkStream` will use to send and receive data.</param>
  /// <param name="ownsSocket">Set to `true` to indicate that the `System.Net.Sockets.NetworkStream` will take ownership of the `System.Net.Sockets.Socket`; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `socket` parameter is `null`.</exception>
  /// <exception cref="T:System.IO.IOException">The `socket` parameter is not connected. -or- the value of the `System.Net.Sockets.Socket.SocketType` property of the `socket` parameter is not `System.Net.Sockets.SocketType.Stream`. -or- the `socket` parameter is in a nonblocking state.</exception>
  public NetworkStream(Socket socket, bool ownsSocket);

  /// <summary>Creates a new instance of the `System.Net.Sockets.NetworkStream` class for the specified `System.Net.Sockets.Socket` with the specified access rights.</summary>
  /// <param name="socket">The `System.Net.Sockets.Socket` that the `System.Net.Sockets.NetworkStream` will use to send and receive data.</param>
  /// <param name="access">A bitwise combination of the `System.IO.FileAccess` values that specify the type of access given to the `System.Net.Sockets.NetworkStream` over the provided `System.Net.Sockets.Socket`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `socket` parameter is `null`.</exception>
  /// <exception cref="T:System.IO.IOException">The `socket` parameter is not connected. -or- the `System.Net.Sockets.Socket.SocketType` property of the `socket` parameter is not `System.Net.Sockets.SocketType.Stream`. -or- the `socket` parameter is in a nonblocking state.</exception>
  public NetworkStream(Socket socket, FileAccess access);

  /// <summary>Creates a new instance of the `System.Net.Sockets.NetworkStream` class for the specified `System.Net.Sockets.Socket` with the specified access rights and the specified `System.Net.Sockets.Socket` ownership.</summary>
  /// <param name="socket">The `System.Net.Sockets.Socket` that the `System.Net.Sockets.NetworkStream` will use to send and receive data.</param>
  /// <param name="access">A bitwise combination of the `System.IO.FileAccess` values that specifies the type of access given to the `System.Net.Sockets.NetworkStream` over the provided `System.Net.Sockets.Socket`.</param>
  /// <param name="ownsSocket">Set to `true` to indicate that the `System.Net.Sockets.NetworkStream` will take ownership of the `System.Net.Sockets.Socket`; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `socket` parameter is `null`.</exception>
  /// <exception cref="T:System.IO.IOException">The `socket` parameter is not connected. -or- The `System.Net.Sockets.Socket.SocketType` property of the `socket` parameter is not `System.Net.Sockets.SocketType.Stream`. -or- The `socket` parameter is in a nonblocking state.</exception>
  public NetworkStream(Socket socket, FileAccess access, bool ownsSocket);

  /// <summary>Begins an asynchronous read from the `System.Net.Sockets.NetworkStream`.</summary>
  /// <param name="buffer">An array of type `System.Byte` that is the location in memory to store data read from the `System.Net.Sockets.NetworkStream`.</param>
  /// <param name="offset">The location in `buffer` to begin storing the data.</param>
  /// <param name="count">The number of bytes to read from the `System.Net.Sockets.NetworkStream`.</param>
  /// <param name="callback">The `System.AsyncCallback` delegate that is executed when `System.Net.Sockets.NetworkStream.BeginRead(System.Byte[],System.Int32,System.Int32,System.AsyncCallback,System.Object)` completes.</param>
  /// <param name="state">An object that contains any additional user-defined data.</param>
  /// <exception cref="T:System.ArgumentNullException">The `buffer` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `offset` parameter is less than 0. -or- The `offset` parameter is greater than the length of the `buffer` paramater. -or- The `size` is less than 0. -or- The `size` is greater than the length of `buffer` minus the value of the `offset` parameter.</exception>
  /// <exception cref="T:System.IO.IOException">The underlying `System.Net.Sockets.Socket` is closed. -or- There was a failure while reading from the network. -or- An error occurred when accessing the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.NetworkStream` is closed.</exception>
  /// <returns>An `System.IAsyncResult` that represents the asynchronous call.</returns>
  public IAsyncResult BeginRead(byte[] buffer, int offset, int count, AsyncCallback callback, object state);

  /// <summary>Begins an asynchronous write to a stream.</summary>
  /// <param name="buffer">An array of type `System.Byte` that contains the data to write to the `System.Net.Sockets.NetworkStream`.</param>
  /// <param name="offset">The location in `buffer` to begin sending the data.</param>
  /// <param name="count">The number of bytes to write to the `System.Net.Sockets.NetworkStream`.</param>
  /// <param name="callback">The `System.AsyncCallback` delegate that is executed when `System.Net.Sockets.NetworkStream.BeginWrite(System.Byte[],System.Int32,System.Int32,System.AsyncCallback,System.Object)` completes.</param>
  /// <param name="state">An object that contains any additional user-defined data.</param>
  /// <exception cref="T:System.ArgumentNullException">The `buffer` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `offset` parameter is less than 0. -or- The `offset` parameter is greater than the length of `buffer`. -or- The `size` parameter is less than 0. -or- The `size` parameter is greater than the length of `buffer` minus the value of the `offset` parameter.</exception>
  /// <exception cref="T:System.IO.IOException">The underlying `System.Net.Sockets.Socket` is closed. -or- There was a failure while writing to the network. -or- An error occurred when accessing the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.NetworkStream` is closed.</exception>
  /// <returns>An `System.IAsyncResult` that represents the asynchronous call.</returns>
  public IAsyncResult BeginWrite(byte[] buffer, int offset, int count, AsyncCallback callback, object state);

  /// <summary>Closes the `System.Net.Sockets.NetworkStream` after waiting the specified time to allow data to be sent.</summary>
  /// <param name="timeout">A 32-bit signed integer that specifies the number of milliseconds to wait to send any remaining data before closing.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `timeout` parameter is less than -1.</exception>
  public void Close(int timeout);

  /// <summary>Closes the `System.Net.Sockets.NetworkStream` after waiting the specified amount of time to allow data to be sent.</summary>
  /// <param name="timeout">The amount of time to wait to send any remaining data before closing.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is less than -1 milliseconds or greater than `System.Int32.MaxValue` milliseconds.</exception>
  public void Close(TimeSpan timeout);

  /// <summary>Handles the end of an asynchronous read.</summary>
  /// <param name="asyncResult">An `System.IAsyncResult` that represents an asynchronous call.</param>
  /// <exception cref="T:System.ArgumentException">The `asyncResult` parameter is `null`.</exception>
  /// <exception cref="T:System.IO.IOException">The underlying `System.Net.Sockets.Socket` is closed. -or- An error occurred when accessing the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.NetworkStream` is closed.</exception>
  /// <returns>The number of bytes read from the `System.Net.Sockets.NetworkStream`, between zero (0) and the number of bytes requested. The method returns zero (0) only if zero bytes were requested or if no more bytes are available because the peer socket performed a graceful shutdown. If zero bytes are requested, read operations might complete immediately or might not complete until at least one byte is available (but without consuming any data).</returns>
  public int EndRead(IAsyncResult asyncResult);

  /// <summary>Handles the end of an asynchronous write.</summary>
  /// <param name="asyncResult">The `System.IAsyncResult` that represents the asynchronous call.</param>
  /// <exception cref="T:System.ArgumentNullException">The `asyncResult` parameter is `null`.</exception>
  /// <exception cref="T:System.IO.IOException">The underlying `System.Net.Sockets.Socket` is closed. -or- An error occurred while writing to the network. -or- An error occurred when accessing the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.NetworkStream` is closed.</exception>
  public void EndWrite(IAsyncResult asyncResult);

  /// <summary>Flushes data from the stream. This method is reserved for future use.</summary>
  public void Flush();

  /// <summary>Flushes data from the stream as an asynchronous operation.</summary>
  /// <param name="cancellationToken">A cancellation token used to propagate notification that this operation should be canceled.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task FlushAsync(CancellationToken cancellationToken);

  /// <summary>Reads data from the `System.Net.Sockets.NetworkStream` and stores it to a byte array.</summary>
  /// <param name="buffer">An array of type `System.Byte` that is the location in memory to store data read from the `System.Net.Sockets.NetworkStream`.</param>
  /// <param name="offset">The location in `buffer` to begin storing the data to.</param>
  /// <param name="count">The number of bytes to read from the `System.Net.Sockets.NetworkStream`.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is less than 0. -or- `offset` is greater than the length of `buffer`. -or- `size` is less than 0. -or- `size` is greater than the length of `buffer` minus `offset`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.NetworkStream` does not support reading.</exception>
  /// <exception cref="T:System.IO.IOException">An error occurred when accessing the socket. -or- There is a failure reading from the network.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.NetworkStream` is closed.</exception>
  /// <returns>The total number of bytes read into the buffer between zero (0) and the requested count. The method returns zero (0) only if zero bytes were requested or if no more bytes are available because the peer socket performed a graceful shutdown.</returns>
  public int Read(byte[] buffer, int offset, int count);

  /// <summary>Reads data from the `System.Net.Sockets.NetworkStream` and stores it to a span of bytes in memory.</summary>
  /// <param name="buffer">A region of memory to store data read from the `System.Net.Sockets.NetworkStream`.</param>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.NetworkStream` does not support reading.</exception>
  /// <exception cref="T:System.IO.IOException">An error occurred when accessing the socket. -or- There is a failure reading from the network.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.NetworkStream` is closed.</exception>
  /// <returns>The total number of bytes read into the buffer, between zero (0) and the length of the buffer. The method returns zero (0) only if zero bytes were requested or if no more bytes are available because the peer socket performed a graceful shutdown.</returns>
  public int Read(Span<byte> buffer);

  /// <summary>Reads data from the `System.Net.Sockets.NetworkStream` and stores it to a specified range of a byte array as an asynchronous operation.</summary>
  /// <param name="buffer">The buffer to write the data into.</param>
  /// <param name="offset">The location in `buffer` to begin storing the data to.</param>
  /// <param name="count">The number of bytes to read from the `System.Net.Sockets.NetworkStream`.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.NetworkStream` does not support reading.</exception>
  /// <exception cref="T:System.IO.IOException">An error occurred when accessing the socket. -or- There is a failure reading from the network.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.NetworkStream` is closed.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous read operation. The value of its `System.Threading.Tasks.Task.Result` property contains the total number of bytes read into `buffer` between zero (0) and the number of bytes requested. The result value is zero (0) only if zero bytes were requested or if no more bytes are available because the peer socket performed a graceful shutdown. If zero bytes are requested, read operations may complete immediately or may not complete until at least one byte is available (but without consuming any data).</returns>
  public Task<int> ReadAsync(byte[] buffer, int offset, int count, CancellationToken cancellationToken);

  /// <summary>Reads data from the `System.Net.Sockets.NetworkStream` and stores it in a byte memory range as an asynchronous operation.</summary>
  /// <param name="buffer">The buffer to write the data to.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.NetworkStream` does not support reading.</exception>
  /// <exception cref="T:System.IO.IOException">An error occurred when accessing the socket. -or- There is a failure reading from the network.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.NetworkStream` is closed.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A `System.Threading.Tasks.ValueTask` that represents the asynchronous read operation. The value of its `System.Threading.Tasks.ValueTask.Result` property contains the total number of bytes read into `buffer` between zero (0) and the number of bytes requested. The result value is zero (0) only if zero bytes were requested or if no more bytes are available because the peer socket performed a graceful shutdown. If zero bytes are requested, read operations may complete immediately or may not complete until at least one byte is available (but without consuming any data).</returns>
  public ValueTask<int> ReadAsync(Memory<byte> buffer, CancellationToken cancellationToken = default);

  /// <summary>Reads a byte from the `System.Net.Sockets.NetworkStream` and advances the position within the stream by one byte, or returns -1 if at the end of the stream.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.NetworkStream` does not support reading.</exception>
  /// <exception cref="T:System.IO.IOException">An error occurred when accessing the socket. -or- There is a failure reading from the network.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.NetworkStream` is closed.</exception>
  /// <returns>The unsigned byte cast to an `System.Int32`, or -1 if at the end of the stream because the peer socket performed a graceful shutdown.</returns>
  public int ReadByte();

  /// <summary>Sets the current position of the stream to the given value. This method is not currently supported and always throws a `System.NotSupportedException`.</summary>
  /// <param name="offset">This parameter is not used.</param>
  /// <param name="origin">This parameter is not used.</param>
  /// <exception cref="T:System.NotSupportedException">Any use of this property.</exception>
  /// <returns>The position in the stream.</returns>
  public long Seek(long offset, SeekOrigin origin);

  /// <summary>Sets the length of the stream. This method always throws a `System.NotSupportedException`.</summary>
  /// <param name="value">This parameter is not used.</param>
  /// <exception cref="T:System.NotSupportedException">Any use of this property.</exception>
  public void SetLength(long value);

  /// <summary>Writes data to the `System.Net.Sockets.NetworkStream` from a specified range of a byte array.</summary>
  /// <param name="buffer">An array of type `System.Byte` that contains the data to write to the `System.Net.Sockets.NetworkStream`.</param>
  /// <param name="offset">The location in `buffer` from which to start writing data.</param>
  /// <param name="count">The number of bytes to write to the `System.Net.Sockets.NetworkStream`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `buffer` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `offset` parameter is less than 0. -or- The `offset` parameter is greater than the length of `buffer`. -or- The `size` parameter is less than 0. -or- The `size` parameter is greater than the length of `buffer` minus the value of the `offset` parameter.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.NetworkStream` does not support writing.</exception>
  /// <exception cref="T:System.IO.IOException">An error occurred when accessing the socket. -or- There was a failure while writing to the network.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.NetworkStream` is closed.</exception>
  public void Write(byte[] buffer, int offset, int count);

  /// <summary>Writes data to the `System.Net.Sockets.NetworkStream` from a read-only byte span.</summary>
  /// <param name="buffer">The data to write to the `System.Net.Sockets.NetworkStream`.</param>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.NetworkStream` does not support writing.</exception>
  /// <exception cref="T:System.IO.IOException">An error occurred when accessing the socket. -or- There was a failure while writing to the network.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.NetworkStream` is closed.</exception>
  public void Write(ReadOnlySpan<byte> buffer);

  /// <summary>Writes data to the `System.Net.Sockets.NetworkStream` from the specified range of a byte array as an asynchronous operation.</summary>
  /// <param name="buffer">A byte array that contains the data to write to the `System.Net.Sockets.NetworkStream`.</param>
  /// <param name="offset">The location in `buffer` from which to start writing data.</param>
  /// <param name="count">The number of bytes to write to the `System.Net.Sockets.NetworkStream`.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentNullException">The `buffer` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `offset` parameter is less than 0. -or- The `offset` parameter is greater than the length of `buffer`. -or- The `size` parameter is less than 0. -or- The `size` parameter is greater than the length of `buffer` minus the value of the `offset` parameter.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.NetworkStream` does not support writing.</exception>
  /// <exception cref="T:System.IO.IOException">There was a failure while writing to the network. -or- An error occurred when accessing the socket.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.NetworkStream` is closed.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteAsync(byte[] buffer, int offset, int count, CancellationToken cancellationToken);

  /// <summary>Writes data to the `System.Net.Sockets.NetworkStream` from a read-only memory byte memory range as an asynchronous operation.</summary>
  /// <param name="buffer">A region of memory that contains the data to write to the `System.Net.Sockets.NetworkStream`.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.NetworkStream` does not support writing.</exception>
  /// <exception cref="T:System.IO.IOException">An error occurred when accessing the socket. -or- There was a failure while writing to the network.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.NetworkStream` is closed.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public ValueTask WriteAsync(ReadOnlyMemory<byte> buffer, CancellationToken cancellationToken = default);

  /// <summary>Writes a byte to the current position in the `System.Net.Sockets.NetworkStream` and advances the position within the stream by one byte.</summary>
  /// <param name="value">The byte to write to the stream.</param>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Sockets.NetworkStream` does not support writing.</exception>
  /// <exception cref="T:System.IO.IOException">An error occurred when accessing the socket. -or- There was a failure while writing to the network.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Sockets.NetworkStream` is closed.</exception>
  public void WriteByte(byte value);
}
