using System.Net.WebSockets;

/// <summary>Represents the result of performing a single `System.Net.WebSockets.WebSocket.ReceiveAsync(System.Memory{System.Byte},System.Threading.CancellationToken)` operation on a `System.Net.WebSockets.WebSocket`.</summary>
public struct ValueWebSocketReceiveResult {

  /// <summary>Gets the number of bytes that the `System.Net.WebSockets.WebSocket` received.</summary>
  /// <returns>The number of bytes that the `System.Net.WebSockets.WebSocket` received.</returns>
  public int Count { get; }

  /// <summary>Gets whether the message has been received completely.</summary>
  /// <returns>`true` if the message was received completely; otherwise, `false`.</returns>
  public bool EndOfMessage { get; }

  /// <summary>Gets the type of the current message.</summary>
  /// <returns>One of the enumeration values that specifies if the current message is a UTF-8, binary, or close message.</returns>
  public WebSocketMessageType MessageType { get; }

  /// <summary>Initializes a new instance of the `System.Net.WebSockets.ValueWebSocketReceiveResult` struct. An instance of this struct represents the result of performing a single `ReceiveAsync` operation on a `System.Net.WebSockets.WebSocket`.</summary>
  /// <param name="count">The number of bytes that the `System.Net.WebSockets.WebSocket` received.</param>
  /// <param name="messageType">One of the enumeration values that indicates whether the current message is a UTF-8 message or a binary message.</param>
  /// <param name="endOfMessage">`true` to indicate the messsage has been received completely; otherwise, `false`.</param>
  public ValueWebSocketReceiveResult(int count, WebSocketMessageType messageType, bool endOfMessage);
}
