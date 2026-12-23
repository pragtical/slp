using System.Net.WebSockets;

/// <summary>Options to use with a `System.Net.WebSockets.ClientWebSocket` object.</summary>
public class ClientWebSocketOptions {

  /// <summary>Gets or sets a collection of client side certificates.</summary>
  /// <returns>A collection of client side certificates.</returns>
  public X509CertificateCollection ClientCertificates { get; set; }

  /// <summary>Gets or sets the cookies associated with the request.</summary>
  /// <returns>The cookies associated with the request.</returns>
  public CookieContainer Cookies { get; set; }

  /// <summary>Gets or sets a value that indicates whether `System.Net.WebSockets.ClientWebSocket.HttpStatusCode` and `System.Net.WebSockets.ClientWebSocket.HttpResponseHeaders` should be set when establishing the connection.</summary>
  public bool CollectHttpResponseDetails { get; set; }

  /// <summary>Gets or sets the credential information for the client.</summary>
  /// <returns>The credential information for the client.</returns>
  public ICredentials Credentials { get; set; }

  /// <summary>Gets or sets the WebSocket protocol keep-alive interval.</summary>
  /// <returns>The WebSocket protocol keep-alive interval.</returns>
  public TimeSpan KeepAliveInterval { get; set; }

  /// <summary>The timeout to use when waiting for the peer's PONG in response to us sending a PING; or `System.TimeSpan.Zero` or `System.Threading.Timeout.InfiniteTimeSpan` to disable waiting for peer's response, and use an unsolicited PONG as a Keep-Alive heartbeat instead. The default is `System.Threading.Timeout.InfiniteTimeSpan`.</summary>
  public TimeSpan KeepAliveTimeout { get; set; }

  /// <summary>Gets or sets the options for the per-message-deflate extension. When present, the options are sent to the server during the handshake phase. If the server supports per-message-deflate and the options are accepted, the `System.Net.WebSockets.WebSocket` instance will be created with compression enabled by default for all messages. Be aware that enabling compression makes the application subject to CRIME/BREACH type of attacks. It is strongly advised to turn off compression when sending data containing secrets by specifying `System.Net.WebSockets.WebSocketMessageFlags.DisableCompression` flag for such messages.</summary>
  public WebSocketDeflateOptions DangerousDeflateOptions { get; set; }

  /// <summary>Gets or sets the proxy for WebSocket requests.</summary>
  /// <returns>The proxy for WebSocket requests.</returns>
  public IWebProxy Proxy { get; set; }

  /// <summary>Gets or sets the callback to validate a server certificate.</summary>
  /// <returns>A callback function to validate the server certificate.</returns>
  public RemoteCertificateValidationCallback RemoteCertificateValidationCallback { get; set; }

  /// <summary>Gets or sets a `System.Boolean` value that indicates if default credentials should be used during WebSocket handshake.</summary>
  /// <returns>`true` if default credentials should be used during WebSocket handshake; otherwise, `false`. The default is `true`.</returns>
  public bool UseDefaultCredentials { get; set; }

  /// <summary>Gets or sets the HTTP version to use.</summary>
  /// <returns>The HTTP message version. The default value is `1.1`.</returns>
  public Version HttpVersion { get; set; }

  /// <summary>Gets or sets the policy that determines how `System.Net.WebSockets.ClientWebSocketOptions.HttpVersion` is interpreted and how the final HTTP version is negotiated with the server.</summary>
  /// <returns>The version policy used when the HTTP connection is established.</returns>
  public HttpVersionPolicy HttpVersionPolicy { get; set; }

  /// <summary>Adds a sub-protocol to be negotiated during the WebSocket connection handshake.</summary>
  /// <param name="subProtocol">The WebSocket sub-protocol to add.</param>
  public void AddSubProtocol(string subProtocol);

  /// <summary>Sets the client buffer parameters.</summary>
  /// <param name="receiveBufferSize">The size, in bytes, of the client receive buffer.</param>
  /// <param name="sendBufferSize">The size, in bytes, of the client send buffer.</param>
  public void SetBuffer(int receiveBufferSize, int sendBufferSize);

  /// <summary>Sets client buffer parameters.</summary>
  /// <param name="receiveBufferSize">The size, in bytes, of the client receive buffer.</param>
  /// <param name="sendBufferSize">The size, in bytes, of the client send buffer.</param>
  /// <param name="buffer">The receive buffer to use.</param>
  public void SetBuffer(int receiveBufferSize, int sendBufferSize, ArraySegment<byte> buffer);

  /// <summary>Creates a HTTP request header and its value.</summary>
  /// <param name="headerName">The name of the HTTP header.</param>
  /// <param name="headerValue">The value of the HTTP header.</param>
  public void SetRequestHeader(string headerName, string headerValue);
}
