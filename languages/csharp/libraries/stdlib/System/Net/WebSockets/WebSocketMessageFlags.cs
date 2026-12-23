using System.Net.WebSockets;

/// <summary>Flags for controlling how the `System.Net.WebSockets.WebSocket` should send a message.</summary>
public enum WebSocketMessageFlags {

  /// <summary>None</summary>
  None,

  /// <summary>Indicates that the data in "buffer" is the last part of a message.</summary>
  EndOfMessage,

  /// <summary>Disables compression for the message if compression has been enabled for the `System.Net.WebSockets.WebSocket` instance.</summary>
  DisableCompression,
}
