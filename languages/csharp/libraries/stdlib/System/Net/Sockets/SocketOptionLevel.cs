using System.Net.Sockets;

/// <summary>Defines socket option levels for the `System.Net.Sockets.Socket.SetSocketOption(System.Net.Sockets.SocketOptionLevel,System.Net.Sockets.SocketOptionName,System.Int32)` and `System.Net.Sockets.Socket.GetSocketOption(System.Net.Sockets.SocketOptionLevel,System.Net.Sockets.SocketOptionName)` methods.</summary>
public enum SocketOptionLevel {

  /// <summary>`System.Net.Sockets.Socket` options apply only to IP sockets.</summary>
  IP,

  /// <summary>`System.Net.Sockets.Socket` options apply only to TCP sockets.</summary>
  Tcp,

  /// <summary>`System.Net.Sockets.Socket` options apply only to UDP sockets.</summary>
  Udp,

  /// <summary>`System.Net.Sockets.Socket` options apply only to IPv6 sockets.</summary>
  IPv6,

  /// <summary>`System.Net.Sockets.Socket` options apply to all sockets.</summary>
  Socket,
}
