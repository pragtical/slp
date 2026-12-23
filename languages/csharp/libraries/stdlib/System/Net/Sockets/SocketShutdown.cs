using System.Net.Sockets;

/// <summary>Defines constants that are used by the `System.Net.Sockets.Socket.Shutdown(System.Net.Sockets.SocketShutdown)` method.</summary>
public enum SocketShutdown {

  /// <summary>Disables a `System.Net.Sockets.Socket` for receiving. This field is constant.</summary>
  Receive,

  /// <summary>Disables a `System.Net.Sockets.Socket` for sending. This field is constant.</summary>
  Send,

  /// <summary>Disables a `System.Net.Sockets.Socket` for both sending and receiving. This field is constant.</summary>
  Both,
}
