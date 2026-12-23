using System.Net;

/// <summary>Provides access to the request and response objects used by the `System.Net.HttpListener` class. This class cannot be inherited.</summary>
public class HttpListenerContext {

  /// <summary>Gets the `System.Net.HttpListenerRequest` that represents a client's request for a resource.</summary>
  /// <returns>An `System.Net.HttpListenerRequest` object that represents the client request.</returns>
  public HttpListenerRequest Request { get; }

  /// <summary>Gets the `System.Net.HttpListenerResponse` object that will be sent to the client in response to the client's request.</summary>
  /// <returns>An `System.Net.HttpListenerResponse` object used to send a response back to the client.</returns>
  public HttpListenerResponse Response { get; }

  /// <summary>Gets an object used to obtain identity, authentication information, and security roles for the client whose request is represented by this `System.Net.HttpListenerContext` object.</summary>
  /// <returns>An `System.Security.Principal.IPrincipal` object that describes the client, or `null` if the `System.Net.HttpListener` that supplied this `System.Net.HttpListenerContext` does not require authentication.</returns>
  public IPrincipal User { get; }

  /// <summary>Accept a WebSocket connection as an asynchronous operation.</summary>
  /// <param name="subProtocol">The supported WebSocket sub-protocol.</param>
  /// <exception cref="T:System.ArgumentException">`subProtocol` is an empty string -or- `subProtocol` contains illegal characters.</exception>
  /// <exception cref="T:System.Net.WebSockets.WebSocketException">An error occurred when sending the response to complete the WebSocket handshake.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns an `System.Net.WebSockets.HttpListenerWebSocketContext` object.</returns>
  public Task<HttpListenerWebSocketContext> AcceptWebSocketAsync(string subProtocol);

  /// <summary>Accept a WebSocket connection specifying the supported WebSocket sub-protocol, receive buffer size, and WebSocket keep-alive interval as an asynchronous operation.</summary>
  /// <param name="subProtocol">The supported WebSocket sub-protocol.</param>
  /// <param name="receiveBufferSize">The receive buffer size in bytes.</param>
  /// <param name="keepAliveInterval">The WebSocket protocol keep-alive interval in milliseconds.</param>
  /// <exception cref="T:System.ArgumentException">`subProtocol` is an empty string -or- `subProtocol` contains illegal characters.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`keepAliveInterval` is too small. -or- `receiveBufferSize` is less than 16 bytes -or- `receiveBufferSize` is greater than 64K bytes.</exception>
  /// <exception cref="T:System.Net.WebSockets.WebSocketException">An error occurred when sending the response to complete the WebSocket handshake.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns an `System.Net.WebSockets.HttpListenerWebSocketContext` object.</returns>
  public Task<HttpListenerWebSocketContext> AcceptWebSocketAsync(string subProtocol, int receiveBufferSize, TimeSpan keepAliveInterval);

  /// <summary>Accept a WebSocket connection specifying the supported WebSocket sub-protocol, receive buffer size, WebSocket keep-alive interval, and the internal buffer as an asynchronous operation.</summary>
  /// <param name="subProtocol">The supported WebSocket sub-protocol.</param>
  /// <param name="receiveBufferSize">The receive buffer size in bytes.</param>
  /// <param name="keepAliveInterval">The WebSocket protocol keep-alive interval in milliseconds.</param>
  /// <param name="internalBuffer">An internal buffer to use for this operation.</param>
  /// <exception cref="T:System.ArgumentException">`subProtocol` is an empty string -or- `subProtocol` contains illegal characters.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`keepAliveInterval` is too small. -or- `receiveBufferSize` is less than 16 bytes -or- `receiveBufferSize` is greater than 64K bytes.</exception>
  /// <exception cref="T:System.Net.WebSockets.WebSocketException">An error occurred when sending the response to complete the WebSocket handshake.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns an `System.Net.WebSockets.HttpListenerWebSocketContext` object.</returns>
  public Task<HttpListenerWebSocketContext> AcceptWebSocketAsync(string subProtocol, int receiveBufferSize, TimeSpan keepAliveInterval, ArraySegment<byte> internalBuffer);

  /// <summary>Accept a WebSocket connection specifying the supported WebSocket sub-protocol and WebSocket keep-alive interval as an asynchronous operation.</summary>
  /// <param name="subProtocol">The supported WebSocket sub-protocol.</param>
  /// <param name="keepAliveInterval">The WebSocket protocol keep-alive interval in milliseconds.</param>
  /// <exception cref="T:System.ArgumentException">`subProtocol` is an empty string -or- `subProtocol` contains illegal characters.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`keepAliveInterval` is too small.</exception>
  /// <exception cref="T:System.Net.WebSockets.WebSocketException">An error occurred when sending the response to complete the WebSocket handshake.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns an `System.Net.WebSockets.HttpListenerWebSocketContext` object.</returns>
  public Task<HttpListenerWebSocketContext> AcceptWebSocketAsync(string subProtocol, TimeSpan keepAliveInterval);
}
