using System.Net.Sockets;

/// <summary>Describes states for a `System.Net.Sockets.Socket`.</summary>
public enum SocketInformationOptions {

  /// <summary>The `System.Net.Sockets.Socket` is nonblocking.</summary>
  NonBlocking,

  /// <summary>The `System.Net.Sockets.Socket` is connected.</summary>
  Connected,

  /// <summary>The `System.Net.Sockets.Socket` is listening for new connections.</summary>
  Listening,

  /// <summary>The `System.Net.Sockets.Socket` uses overlapped I/O.</summary>
  UseOnlyOverlappedIO,
}
