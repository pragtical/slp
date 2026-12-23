using System.Net.Sockets;

/// <summary>Specifies socket send and receive behaviors.</summary>
public enum SocketFlags {

  /// <summary>Use no flags for this call.</summary>
  None,

  /// <summary>Process out-of-band data.</summary>
  OutOfBand,

  /// <summary>Peek at the incoming message.</summary>
  Peek,

  /// <summary>Send without using routing tables.</summary>
  DontRoute,

  /// <summary>The message was too large to fit into the specified buffer and was truncated.</summary>
  Truncated,

  /// <summary>Indicates that the control data did not fit into an internal 64-KB buffer and was truncated.</summary>
  ControlDataTruncated,

  /// <summary>Indicates a broadcast packet.</summary>
  Broadcast,

  /// <summary>Indicates a multicast packet.</summary>
  Multicast,

  /// <summary>Partial send or receive for message.</summary>
  Partial,
}
