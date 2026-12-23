using System.Net.WebSockets;

/// <summary>Used for accessing the information in the WebSocket handshake.</summary>
public class WebSocketContext {

  /// <summary>The cookies that were passed to the server during the opening handshake.</summary>
  /// <returns>Returns `System.Net.CookieCollection`.</returns>
  public CookieCollection CookieCollection { get; }

  /// <summary>The HTTP headers that were sent to the server during the opening handshake.</summary>
  /// <returns>Returns `System.Collections.Specialized.NameValueCollection`.</returns>
  public NameValueCollection Headers { get; }

  /// <summary>Whether the WebSocket client is authenticated.</summary>
  /// <returns>Returns `System.Boolean`.</returns>
  public bool IsAuthenticated { get; }

  /// <summary>Whether the WebSocket client connected from the local machine.</summary>
  /// <returns>Returns `System.Boolean`.</returns>
  public bool IsLocal { get; }

  /// <summary>Whether the WebSocket connection is secured using Secure Sockets Layer (SSL).</summary>
  /// <returns>Returns `System.Boolean`.</returns>
  public bool IsSecureConnection { get; }

  /// <summary>The value of the Origin HTTP header included in the opening handshake.</summary>
  /// <returns>Returns `System.String`.</returns>
  public string Origin { get; }

  /// <summary>The URI requested by the WebSocket client.</summary>
  /// <returns>Returns `System.Uri`.</returns>
  public Uri RequestUri { get; }

  /// <summary>The value of the SecWebSocketKey HTTP header included in the opening handshake.</summary>
  /// <returns>Returns `System.String`.</returns>
  public string SecWebSocketKey { get; }

  /// <summary>The value of the SecWebSocketKey HTTP header included in the opening handshake.</summary>
  /// <returns>Returns `System.Collections.Generic.IEnumerable`.</returns>
  public IEnumerable<string> SecWebSocketProtocols { get; }

  /// <summary>The list of subprotocols requested by the WebSocket client.</summary>
  /// <returns>Returns `System.String`.</returns>
  public string SecWebSocketVersion { get; }

  /// <summary>An object used to obtain identity, authentication information, and security roles for the WebSocket client.</summary>
  /// <returns>Returns `System.Security.Principal.IPrincipal`.</returns>
  public IPrincipal User { get; }

  /// <summary>The WebSocket instance used to interact (send/receive/close/etc) with the WebSocket connection.</summary>
  /// <returns>Returns `System.Net.WebSockets.WebSocket`.</returns>
  public WebSocket WebSocket { get; }
}
