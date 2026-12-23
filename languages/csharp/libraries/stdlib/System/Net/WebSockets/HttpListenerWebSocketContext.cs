using System.Net.WebSockets;

/// <summary>Provides access to information received by the `System.Net.HttpListener` class when accepting WebSocket connections.</summary>
public class HttpListenerWebSocketContext : WebSocketContext {

  /// <summary>Gets the cookies received by the `System.Net.HttpListener` object in the WebSocket opening handshake.</summary>
  /// <returns>The cookies received by the `System.Net.HttpListener` object.</returns>
  public CookieCollection CookieCollection { get; }

  /// <summary>Gets the HTTP headers received by the `System.Net.HttpListener` object in the WebSocket opening handshake.</summary>
  /// <returns>The HTTP headers received by the `System.Net.HttpListener` object.</returns>
  public NameValueCollection Headers { get; }

  /// <summary>Gets a value that indicates if the WebSocket client is authenticated.</summary>
  /// <returns>`true` if the WebSocket client is authenticated; otherwise, `false`.</returns>
  public bool IsAuthenticated { get; }

  /// <summary>Gets a value that indicates if the WebSocket client connected from the local machine.</summary>
  /// <returns>`true` if the WebSocket client connected from the local machine; otherwise, `false`.</returns>
  public bool IsLocal { get; }

  /// <summary>Gets a value that indicates if the WebSocket connection is secured using Secure Sockets Layer (SSL).</summary>
  /// <returns>`true` if the WebSocket connection is secured using SSL; otherwise, `false`.</returns>
  public bool IsSecureConnection { get; }

  /// <summary>Gets the value of the Origin HTTP header included in the WebSocket opening handshake.</summary>
  /// <returns>The value of the Origin HTTP header.</returns>
  public string Origin { get; }

  /// <summary>Gets the URI requested by the WebSocket client.</summary>
  /// <returns>The URI requested by the WebSocket client.</returns>
  public Uri RequestUri { get; }

  /// <summary>Gets the value of the SecWebSocketKey HTTP header included in the WebSocket opening handshake.</summary>
  /// <returns>The value of the SecWebSocketKey HTTP header.</returns>
  public string SecWebSocketKey { get; }

  /// <summary>Gets the list of the Secure WebSocket protocols included in the WebSocket opening handshake.</summary>
  /// <returns>The list of the Secure WebSocket protocols.</returns>
  public IEnumerable<string> SecWebSocketProtocols { get; }

  /// <summary>Gets the list of sub-protocols requested by the WebSocket client.</summary>
  /// <returns>The list of sub-protocols requested by the WebSocket client.</returns>
  public string SecWebSocketVersion { get; }

  /// <summary>Gets an object used to obtain identity, authentication information, and security roles for the WebSocket client.</summary>
  /// <returns>The identity, authentication information, and security roles for the WebSocket client.</returns>
  public IPrincipal User { get; }

  /// <summary>Gets the `System.Net.WebSockets.WebSocket` instance used to send and receive data over the `System.Net.WebSockets.WebSocket` connection.</summary>
  /// <returns>The `System.Net.WebSockets.WebSocket` instance used to send and receive data over the `System.Net.WebSockets.WebSocket` connection.</returns>
  public WebSocket WebSocket { get; }
}
