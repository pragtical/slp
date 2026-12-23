using System.Net.WebSockets;

/// <summary>Provides a client for connecting to WebSocket services.</summary>
public class ClientWebSocket : WebSocket {

  /// <summary>Gets the reason why the close handshake was initiated on `System.Net.WebSockets.ClientWebSocket` instance.</summary>
  /// <returns>The reason why the close handshake was initiated.</returns>
  public Nullable<WebSocketCloseStatus> CloseStatus { get; }

  /// <summary>Gets a description of the reason why the `System.Net.WebSockets.ClientWebSocket` instance was closed.</summary>
  /// <returns>The description of the reason why the `System.Net.WebSockets.ClientWebSocket` instance was closed.</returns>
  public string CloseStatusDescription { get; }

  /// <summary>Gets the upgrade response status code if `System.Net.WebSockets.ClientWebSocketOptions.CollectHttpResponseDetails` is set.</summary>
  public HttpStatusCode HttpStatusCode { get; }

  /// <summary>Gets (if `System.Net.WebSockets.ClientWebSocketOptions.CollectHttpResponseDetails` is set) or sets the upgrade response headers.</summary>
  public IReadOnlyDictionary<string,IEnumerable<string>> HttpResponseHeaders { get; set; }

  /// <summary>Gets the WebSocket options for the `System.Net.WebSockets.ClientWebSocket` instance.</summary>
  /// <returns>The WebSocket options for the `System.Net.WebSockets.ClientWebSocket` instance.</returns>
  public ClientWebSocketOptions Options { get; }

  /// <summary>Gets the WebSocket state of the `System.Net.WebSockets.ClientWebSocket` instance.</summary>
  /// <returns>The WebSocket state of the `System.Net.WebSockets.ClientWebSocket` instance.</returns>
  public WebSocketState State { get; }

  /// <summary>Gets the supported WebSocket sub-protocol for the `System.Net.WebSockets.ClientWebSocket` instance.</summary>
  /// <returns>The supported WebSocket sub-protocol.</returns>
  public string SubProtocol { get; }

  /// <summary>Creates an instance of the `System.Net.WebSockets.ClientWebSocket` class.</summary>
  public ClientWebSocket();

  /// <summary>Aborts the connection and cancels any pending IO operations.</summary>
  public void Abort();

  /// <summary>Close the `System.Net.WebSockets.ClientWebSocket` instance as an asynchronous operation.</summary>
  /// <param name="closeStatus">The WebSocket close status.</param>
  /// <param name="statusDescription">A description of the close status.</param>
  /// <param name="cancellationToken">A cancellation token used to propagate notification that this operation should be canceled.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task CloseAsync(WebSocketCloseStatus closeStatus, string statusDescription, CancellationToken cancellationToken);

  /// <summary>Close the output for the `System.Net.WebSockets.ClientWebSocket` instance as an asynchronous operation.</summary>
  /// <param name="closeStatus">The WebSocket close status.</param>
  /// <param name="statusDescription">A description of the close status.</param>
  /// <param name="cancellationToken">A cancellation token used to propagate notification that this operation should be canceled.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task CloseOutputAsync(WebSocketCloseStatus closeStatus, string statusDescription, CancellationToken cancellationToken);

  /// <summary>Connects to a WebSocket server as an asynchronous operation.</summary>
  /// <param name="uri">The URI of the WebSocket server to connect to.</param>
  /// <param name="cancellationToken">A cancellation token used to propagate notification that the operation should be canceled.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task ConnectAsync(Uri uri, CancellationToken cancellationToken);

  /// <summary>Connects to a WebSocket server as an asynchronous operation.</summary>
  /// <param name="uri">The URI of the WebSocket server to connect to.</param>
  /// <param name="invoker">The `System.Net.Http.HttpMessageInvoker` instance to use for connecting.</param>
  /// <param name="cancellationToken">A cancellation token used to propagate notification that the operation should be canceled.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task ConnectAsync(Uri uri, HttpMessageInvoker invoker, CancellationToken cancellationToken);

  /// <summary>Releases the unmanaged resources used by the `System.Net.WebSockets.ClientWebSocket` instance.</summary>
  public void Dispose();

  /// <summary>Receives data on `System.Net.WebSockets.ClientWebSocket` as an asynchronous operation.</summary>
  /// <param name="buffer">The buffer to receive the response.</param>
  /// <param name="cancellationToken">A cancellation token used to propagate notification that this operation should be canceled.</param>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.WebSockets.ClientWebSocket` is not connected.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.WebSockets.ClientWebSocket` has been closed.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<WebSocketReceiveResult> ReceiveAsync(ArraySegment<byte> buffer, CancellationToken cancellationToken);

  /// <summary>Receives data on `System.Net.WebSockets.ClientWebSocket` as an asynchronous operation.</summary>
  /// <param name="buffer">The region of memory to receive the response.</param>
  /// <param name="cancellationToken">A cancellation token used to propagate notification that this operation should be canceled.</param>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.WebSockets.ClientWebSocket` is not connected.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.WebSockets.ClientWebSocket` has been closed.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public ValueTask<ValueWebSocketReceiveResult> ReceiveAsync(Memory<byte> buffer, CancellationToken cancellationToken);

  /// <summary>Sends data on `System.Net.WebSockets.ClientWebSocket` as an asynchronous operation.</summary>
  /// <param name="buffer">The buffer containing the message to be sent.</param>
  /// <param name="messageType">One of the enumeration values that specifies whether the buffer is clear text or in a binary format.</param>
  /// <param name="endOfMessage">`true` to indicate this is the final asynchronous send; otherwise, `false`.</param>
  /// <param name="cancellationToken">A cancellation token used to propagate notification that this operation should be canceled.</param>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.WebSockets.ClientWebSocket` is not connected.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.WebSockets.ClientWebSocket` has been closed.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task SendAsync(ArraySegment<byte> buffer, WebSocketMessageType messageType, bool endOfMessage, CancellationToken cancellationToken);

  /// <summary>Sends data on `System.Net.WebSockets.ClientWebSocket` from a read-only byte memory range as an asynchronous operation.</summary>
  /// <param name="buffer">The region of memory containing the message to be sent.</param>
  /// <param name="messageType">One of the enumeration values that specifies whether the buffer is clear text or in a binary format.</param>
  /// <param name="endOfMessage">`true` to indicate this is the final asynchronous send; otherwise, `false`.</param>
  /// <param name="cancellationToken">A cancellation token used to propagate notification that this operation should be canceled.</param>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.WebSockets.ClientWebSocket` is not connected.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.WebSockets.ClientWebSocket` has been closed.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public ValueTask SendAsync(ReadOnlyMemory<byte> buffer, WebSocketMessageType messageType, bool endOfMessage, CancellationToken cancellationToken);

  /// <summary>Sends data on `System.Net.WebSockets.ClientWebSocket` from a read-only byte memory range as an asynchronous operation.</summary>
  /// <param name="buffer">The region of memory containing the message to be sent.</param>
  /// <param name="messageType">One of the enumeration values that specifies whether the buffer is clear text or in a binary format.</param>
  /// <param name="messageFlags">A bitwise combination of the enumeration values that specifies how the message will be sent.</param>
  /// <param name="cancellationToken">A cancellation token used to propagate notification that this operation should be canceled.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public ValueTask SendAsync(ReadOnlyMemory<byte> buffer, WebSocketMessageType messageType, WebSocketMessageFlags messageFlags, CancellationToken cancellationToken);
}
