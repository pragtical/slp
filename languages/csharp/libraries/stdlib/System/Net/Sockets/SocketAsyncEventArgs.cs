using System.Net.Sockets;

/// <summary>Represents an asynchronous socket operation.</summary>
public class SocketAsyncEventArgs : EventArgs {

  /// <summary>Gets or sets the socket to use or the socket created for accepting a connection with an asynchronous socket method.</summary>
  /// <returns>The `System.Net.Sockets.Socket` to use or the socket created for accepting a connection with an asynchronous socket method.</returns>
  public Socket AcceptSocket { get; set; }

  /// <summary>Gets the data buffer to use with an asynchronous socket method.</summary>
  /// <returns>A `System.Byte` array that represents the data buffer to use with an asynchronous socket method.</returns>
  public byte[] Buffer { get; }

  /// <summary>Gets or sets an array of data buffers to use with an asynchronous socket method.</summary>
  /// <exception cref="T:System.ArgumentException">There are ambiguous buffers specified on a set operation. This exception occurs if the `System.Net.Sockets.SocketAsyncEventArgs.Buffer` property has been set to a non-null value and an attempt was made to set the `System.Net.Sockets.SocketAsyncEventArgs.BufferList` property to a non-null value.</exception>
  /// <returns>An `System.Collections.IList` that represents an array of data buffers to use with an asynchronous socket method.</returns>
  public IList<ArraySegment<byte>> BufferList { get; set; }

  /// <summary>Gets the number of bytes transferred in the socket operation.</summary>
  /// <returns>An `System.Int32` that contains the number of bytes transferred in the socket operation.</returns>
  public int BytesTransferred { get; }

  /// <summary>Gets the exception in the case of a connection failure when a `System.Net.DnsEndPoint` was used.</summary>
  /// <returns>An `System.Exception` that indicates the cause of the connection error when a `System.Net.DnsEndPoint` was specified for the `System.Net.Sockets.SocketAsyncEventArgs.RemoteEndPoint` property.</returns>
  public Exception ConnectByNameError { get; }

  /// <summary>The created and connected `System.Net.Sockets.Socket` object after successful completion of the `erload:System.Net.Sockets.Socket.ConnectAsync` method.</summary>
  /// <returns>The connected `System.Net.Sockets.Socket` object.</returns>
  public Socket ConnectSocket { get; }

  /// <summary>Gets the maximum amount of data, in bytes, to send or receive in an asynchronous operation.</summary>
  /// <returns>An `System.Int32` that contains the maximum amount of data, in bytes, to send or receive.</returns>
  public int Count { get; }

  /// <summary>Gets or sets a value that specifies if socket can be reused after a disconnect operation.</summary>
  /// <returns>A `System.Boolean` that specifies if socket can be reused after a disconnect operation.</returns>
  public bool DisconnectReuseSocket { get; set; }

  /// <summary>Gets the type of socket operation most recently performed with this context object.</summary>
  /// <returns>A `System.Net.Sockets.SocketAsyncOperation` instance that indicates the type of socket operation most recently performed with this context object.</returns>
  public SocketAsyncOperation LastOperation { get; }

  /// <summary>Gets the region of memory to use as a buffer with an asynchronous socket method.</summary>
  /// <returns>A region of memory that represents the data buffer to use with an asynchronous socket method.</returns>
  public Memory<byte> MemoryBuffer { get; }

  /// <summary>Gets the offset, in bytes, into the data buffer referenced by the `System.Net.Sockets.SocketAsyncEventArgs.Buffer` property.</summary>
  /// <returns>An `System.Int32` that contains the offset, in bytes, into the data buffer referenced by the `System.Net.Sockets.SocketAsyncEventArgs.Buffer` property.</returns>
  public int Offset { get; }

  /// <summary>Gets the IP address and interface of a received packet.</summary>
  /// <returns>An `System.Net.Sockets.IPPacketInformation` instance that contains the destination IP address and interface of a received packet.</returns>
  public IPPacketInformation ReceiveMessageFromPacketInfo { get; }

  /// <summary>Gets or sets the remote IP endpoint for an asynchronous operation.</summary>
  /// <returns>An `System.Net.EndPoint` that represents the remote IP endpoint for an asynchronous operation.</returns>
  public EndPoint RemoteEndPoint { get; set; }

  /// <summary>Gets or sets an array of buffers to be sent for an asynchronous operation used by the `System.Net.Sockets.Socket.SendPacketsAsync(System.Net.Sockets.SocketAsyncEventArgs)` method.</summary>
  /// <returns>An array of `System.Net.Sockets.SendPacketsElement` objects that represent an array of buffers to be sent.</returns>
  public SendPacketsElement[] SendPacketsElements { get; set; }

  /// <summary>Gets or sets a bitwise combination of `System.Net.Sockets.TransmitFileOptions` values for an asynchronous operation used by the `System.Net.Sockets.Socket.SendPacketsAsync(System.Net.Sockets.SocketAsyncEventArgs)` method.</summary>
  /// <returns>A `System.Net.Sockets.TransmitFileOptions` that contains a bitwise combination of values that are used with an asynchronous operation.</returns>
  public TransmitFileOptions SendPacketsFlags { get; set; }

  /// <summary>Gets or sets the size, in bytes, of the data block used in the send operation.</summary>
  /// <returns>An `System.Int32` that contains the size, in bytes, of the data block used in the send operation.</returns>
  public int SendPacketsSendSize { get; set; }

  /// <summary>Gets or sets the result of the asynchronous socket operation.</summary>
  /// <returns>A `System.Net.Sockets.SocketError` that represents the result of the asynchronous socket operation.</returns>
  public SocketError SocketError { get; set; }

  /// <summary>Gets the results of an asynchronous socket operation or sets the behavior of an asynchronous operation.</summary>
  /// <returns>A `System.Net.Sockets.SocketFlags` that represents the results of an asynchronous socket operation.</returns>
  public SocketFlags SocketFlags { get; set; }

  /// <summary>Gets or sets a user or application object associated with this asynchronous socket operation.</summary>
  /// <returns>An object that represents the user or application object associated with this asynchronous socket operation.</returns>
  public object UserToken { get; set; }

  /// <summary>The event used to complete an asynchronous operation.</summary>
  public event EventHandler<SocketAsyncEventArgs> Completed;

  /// <summary>Creates an empty `System.Net.Sockets.SocketAsyncEventArgs` instance.</summary>
  /// <exception cref="T:System.NotSupportedException">The platform is not supported.</exception>
  public SocketAsyncEventArgs();

  /// <summary>Initializes the `System.Net.Sockets.SocketAsyncEventArgs`.</summary>
  /// <param name="unsafeSuppressExecutionContextFlow">Whether to disable the capturing and flow of execution context. Execution context flow should only be disabled if it's handled by higher layers.</param>
  public SocketAsyncEventArgs(bool unsafeSuppressExecutionContextFlow);

  /// <summary>Releases the unmanaged resources used by the `System.Net.Sockets.SocketAsyncEventArgs` instance and optionally disposes of the managed resources.</summary>
  public void Dispose();

  /// <summary>Sets the data buffer to use with an asynchronous socket method.</summary>
  /// <param name="buffer">The data buffer to use with an asynchronous socket method.</param>
  /// <param name="offset">The offset, in bytes, in the data buffer where the operation starts.</param>
  /// <param name="count">The maximum amount of data, in bytes, to send or receive in the buffer.</param>
  /// <exception cref="T:System.ArgumentException">There are ambiguous buffers specified. This exception occurs if the `System.Net.Sockets.SocketAsyncEventArgs.Buffer` property is also not null and the `System.Net.Sockets.SocketAsyncEventArgs.BufferList` property is also not null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">An argument was out of range. This exception occurs if the `offset` parameter is less than zero or greater than the length of the array in the `System.Net.Sockets.SocketAsyncEventArgs.Buffer` property. This exception also occurs if the `count` parameter is less than zero or greater than the length of the array in the `System.Net.Sockets.SocketAsyncEventArgs.Buffer` property minus the `offset` parameter.</exception>
  public void SetBuffer(byte[] buffer, int offset, int count);

  /// <summary>Sets the data buffer to use with an asynchronous socket method.</summary>
  /// <param name="offset">The offset, in bytes, in the data buffer where the operation starts.</param>
  /// <param name="count">The maximum amount of data, in bytes, to send or receive in the buffer.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">An argument was out of range. This exception occurs if the `offset` parameter is less than zero or greater than the length of the array in the `System.Net.Sockets.SocketAsyncEventArgs.Buffer` property. This exception also occurs if the `count` parameter is less than zero or greater than the length of the array in the `System.Net.Sockets.SocketAsyncEventArgs.Buffer` property minus the `offset` parameter.</exception>
  public void SetBuffer(int offset, int count);

  /// <summary>Sets the region of memory to use as a buffer with an asynchronous socket method.</summary>
  /// <param name="buffer">The region of memory to use as a buffer with an asynchronous socket method.</param>
  public void SetBuffer(Memory<byte> buffer);
}
