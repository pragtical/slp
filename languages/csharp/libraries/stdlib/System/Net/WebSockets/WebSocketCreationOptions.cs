using System.Net.WebSockets;

/// <summary>Options that control how a `System.Net.WebSockets.WebSocket` is created.</summary>
public class WebSocketCreationOptions {

  /// <summary>Defines if this websocket is the server-side of the connection. The default value is `false`.</summary>
  public bool IsServer { get; set; }

  /// <summary>The agreed upon sub-protocol that was used when creating the connection.</summary>
  public string SubProtocol { get; set; }

  /// <summary>The keep-alive interval to use, or `System.TimeSpan.Zero` or `System.Threading.Timeout.InfiniteTimeSpan` to disable keep-alives. The default is `System.TimeSpan.Zero`.</summary>
  public TimeSpan KeepAliveInterval { get; set; }

  /// <summary>The timeout to use when waiting for the peer's PONG in response to us sending a PING; or `System.TimeSpan.Zero` or `System.Threading.Timeout.InfiniteTimeSpan` to disable waiting for peer's response, and use an unsolicited PONG as a Keep-Alive heartbeat instead. The default is `System.Threading.Timeout.InfiniteTimeSpan`.</summary>
  public TimeSpan KeepAliveTimeout { get; set; }

  /// <summary>The agreed upon options for per message deflate. Be aware that enabling compression makes the application subject to CRIME/BREACH type of attacks. It is strongly advised to turn off compression when sending data containing secrets by specifying `System.Net.WebSockets.WebSocketMessageFlags.DisableCompression` flag for such messages.</summary>
  public WebSocketDeflateOptions DangerousDeflateOptions { get; set; }

  /// <summary>Creates an instance of the `System.Net.WebSockets.WebSocketCreationOptions` class.</summary>
  public WebSocketCreationOptions();
}
