using System.Net.WebSockets;

/// <summary>Options to enable per-message deflate compression for `System.Net.WebSockets.WebSocket`.</summary>
public class WebSocketDeflateOptions {

  /// <summary>This parameter indicates the base-2 logarithm for the LZ77 sliding window size used by the client to compress messages and by the server to decompress them. Must be a value between 9 and 15. The default is 15.</summary>
  public int ClientMaxWindowBits { get; set; }

  /// <summary>When `true` the client-side of the connection indicates that it will persist the deflate context accross messages. The default is `true`.</summary>
  public bool ClientContextTakeover { get; set; }

  /// <summary>This parameter indicates the base-2 logarithm for the LZ77 sliding window size used by the server to compress messages and by the client to decompress them. Must be a value between 9 and 15. The default is 15.</summary>
  public int ServerMaxWindowBits { get; set; }

  /// <summary>When `true` the server-side of the connection indicates that it will persist the deflate context accross messages. The default is `true`.</summary>
  public bool ServerContextTakeover { get; set; }

  /// <summary>Creates an instance of the `System.Net.WebSockets.WebSocketDeflateOptions` class.</summary>
  public WebSocketDeflateOptions();
}
