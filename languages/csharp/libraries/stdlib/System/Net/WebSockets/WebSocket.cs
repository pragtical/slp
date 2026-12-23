using System.Net.WebSockets;

/// <summary>The WebSocket class allows applications to send and receive data after the WebSocket upgrade has completed.</summary>
public class WebSocket {

  /// <summary>Indicates the reason why the remote endpoint initiated the close handshake.</summary>
  /// <returns>Returns `System.Net.WebSockets.WebSocketCloseStatus`.</returns>
  public Nullable<WebSocketCloseStatus> CloseStatus { get; }

  /// <summary>Allows the remote endpoint to describe the reason why the connection was closed.</summary>
  /// <returns>Returns `System.String`.</returns>
  public string CloseStatusDescription { get; }

  /// <summary>Gets the default WebSocket protocol keep-alive interval.</summary>
  /// <returns>The default WebSocket protocol keep-alive interval. The typical value for this interval is 30 seconds (as defined by the OS or the .NET platform). It is used to initialize `System.Net.WebSockets.ClientWebSocketOptions.KeepAliveInterval` value.</returns>
  public static TimeSpan DefaultKeepAliveInterval { get; }

  /// <summary>Returns the current state of the WebSocket connection.</summary>
  /// <returns>The current state of the WebSocket connection.</returns>
  public WebSocketState State { get; }

  /// <summary>Gets the subprotocol that was negotiated during the opening handshake.</summary>
  /// <returns>The subprotocol that was negotiated during the opening handshake.</returns>
  public string SubProtocol { get; }

  /// <summary>Aborts the WebSocket connection and cancels any pending IO operations.</summary>
  public void Abort();

  /// <summary>Closes the WebSocket connection as an asynchronous operation using the close handshake defined in the WebSocket protocol specification section 7.</summary>
  /// <param name="closeStatus">Indicates the reason for closing the WebSocket connection.</param>
  /// <param name="statusDescription">Specifies a human readable explanation as to why the connection is closed.</param>
  /// <param name="cancellationToken">The token that can be used to propagate notification that operations should be canceled.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task CloseAsync(WebSocketCloseStatus closeStatus, string statusDescription, CancellationToken cancellationToken);

  /// <summary>Initiates or completes the close handshake defined in the WebSocket protocol specification section 7.</summary>
  /// <param name="closeStatus">Indicates the reason for closing the WebSocket connection.</param>
  /// <param name="statusDescription">Allows applications to specify a human readable explanation as to why the connection is closed.</param>
  /// <param name="cancellationToken">The token that can be used to propagate notification that operations should be canceled.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task CloseOutputAsync(WebSocketCloseStatus closeStatus, string statusDescription, CancellationToken cancellationToken);

  /// <summary>Create client buffers to use with this `System.Net.WebSockets.WebSocket` instance.</summary>
  /// <param name="receiveBufferSize">The size, in bytes, of the client receive buffer.</param>
  /// <param name="sendBufferSize">The size, in bytes, of the send buffer.</param>
  /// <returns>An array with the client buffers.</returns>
  public static ArraySegment<byte> CreateClientBuffer(int receiveBufferSize, int sendBufferSize);

  /// <summary>Allows callers to create a client side WebSocket class which will use the WSPC for framing purposes.</summary>
  /// <param name="innerStream">The connection to be used for IO operations.</param>
  /// <param name="subProtocol">The subprotocol accepted by the client.</param>
  /// <param name="receiveBufferSize">The size in bytes of the client WebSocket receive buffer.</param>
  /// <param name="sendBufferSize">The size in bytes of the client WebSocket send buffer.</param>
  /// <param name="keepAliveInterval">Determines how regularly a frame is sent over the connection as a keep-alive. Applies only when the connection is idle.</param>
  /// <param name="useZeroMaskingKey">Indicates whether a random key or a static key (just zeros) should be used for the WebSocket masking.</param>
  /// <param name="internalBuffer">Will be used as the internal buffer in the WPC. The size has to be at least `2 * ReceiveBufferSize + SendBufferSize + 256 + 20 (16 on 32-bit)`.</param>
  /// <returns>Returns `System.Net.WebSockets.WebSocket`.</returns>
  public static WebSocket CreateClientWebSocket(Stream innerStream, string subProtocol, int receiveBufferSize, int sendBufferSize, TimeSpan keepAliveInterval, bool useZeroMaskingKey, ArraySegment<byte> internalBuffer);

  /// <summary>Creates a new `System.Net.WebSockets.WebSocket` object that operates on the specified stream, which represents a web socket connection.</summary>
  /// <param name="stream">The stream for the connection.</param>
  /// <param name="isServer">`true` to indicate it's the server-side of the connection; `false` if it's the client-side.</param>
  /// <param name="subProtocol">The agreed upon sub-protocol that was used when creating the connection.</param>
  /// <param name="keepAliveInterval">The keep-alive interval to use, or `System.Threading.Timeout.InfiniteTimeSpan` to disable keep-alives.</param>
  /// <returns>The new web socket.</returns>
  public static WebSocket CreateFromStream(Stream stream, bool isServer, string subProtocol, TimeSpan keepAliveInterval);

  /// <summary>Creates a `System.Net.WebSockets.WebSocket` that operates on a `System.IO.Stream` representing a web socket connection.</summary>
  /// <param name="stream">The `System.IO.Stream` for the connection.</param>
  /// <param name="options">The options with which the websocket must be created.</param>
  /// <returns>The created web socket.</returns>
  public static WebSocket CreateFromStream(Stream stream, WebSocketCreationOptions options);

  /// <summary>Creates a WebSocket server buffer.</summary>
  /// <param name="receiveBufferSize">The size, in bytes, of the desired buffer.</param>
  /// <returns>Returns `System.ArraySegment`.</returns>
  public static ArraySegment<byte> CreateServerBuffer(int receiveBufferSize);

  /// <summary>Used to clean up unmanaged resources for ASP.NET and self-hosted implementations.</summary>
  public void Dispose();

  /// <summary>Returns a value that indicates if the WebSocket instance is targeting .NET Framework 4.5.</summary>
  /// <returns>`true` if the `System.Net.WebSockets.WebSocket` is targeting .NET Framework 4.5; otherwise, `false`.</returns>
  public static bool IsApplicationTargeting45();

  /// <summary>Receives data from the `System.Net.WebSockets.WebSocket` connection asynchronously.</summary>
  /// <param name="buffer">References the application buffer that is the storage location for the received data.</param>
  /// <param name="cancellationToken">Propagates the notification that operations should be canceled.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns a `System.Net.WebSockets.WebSocketReceiveResult` object that represents the received data.</returns>
  public Task<WebSocketReceiveResult> ReceiveAsync(ArraySegment<byte> buffer, CancellationToken cancellationToken);

  /// <summary>Receives data from the `System.Net.WebSockets.WebSocket` connection asynchronously.</summary>
  /// <param name="buffer">The application buffer that is the storage location for the received data.</param>
  /// <param name="cancellationToken">The cancellation token to use to cancel the receive operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.ValueTask.Result` property on the task object returns a `System.Net.WebSockets.ValueWebSocketReceiveResult` object that represents the received data.</returns>
  public ValueTask<ValueWebSocketReceiveResult> ReceiveAsync(Memory<byte> buffer, CancellationToken cancellationToken);

  /// <summary>Allows callers to register prefixes for WebSocket requests (ws and wss).</summary>
  public static void RegisterPrefixes();

  /// <summary>Sends data over the `System.Net.WebSockets.WebSocket` connection asynchronously.</summary>
  /// <param name="buffer">The buffer to be sent over the connection.</param>
  /// <param name="messageType">Indicates whether the application is sending a binary or text message.</param>
  /// <param name="endOfMessage">Indicates whether the data in "buffer" is the last part of a message.</param>
  /// <param name="cancellationToken">The token that propagates the notification that operations should be canceled.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task SendAsync(ArraySegment<byte> buffer, WebSocketMessageType messageType, bool endOfMessage, CancellationToken cancellationToken);

  /// <summary>Sends data over the `System.Net.WebSockets.WebSocket` connection asynchronously.</summary>
  /// <param name="buffer">The buffer to be sent over the connection.</param>
  /// <param name="messageType">One of the enumeration values that indicates whether the application is sending a binary or text message.</param>
  /// <param name="endOfMessage">`true` to indicate the data in "buffer" is the last part of a message; otherwise, `false`.</param>
  /// <param name="cancellationToken">The cancellation token to use to cancel the send operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public ValueTask SendAsync(ReadOnlyMemory<byte> buffer, WebSocketMessageType messageType, bool endOfMessage, CancellationToken cancellationToken);

  /// <summary>Sends data over the `System.Net.WebSockets.WebSocket` connection asynchronously.</summary>
  /// <param name="buffer">The buffer to be sent over the connection.</param>
  /// <param name="messageType">One of the enumeration values that indicates whether the application is sending a binary or text message.</param>
  /// <param name="messageFlags">Flags for controlling how the `System.Net.WebSockets.WebSocket` should send a message.</param>
  /// <param name="cancellationToken">The cancellation token to use to cancel the send operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public ValueTask SendAsync(ReadOnlyMemory<byte> buffer, WebSocketMessageType messageType, WebSocketMessageFlags messageFlags, CancellationToken cancellationToken);
}
