using System.Net.Sockets;

/// <summary>The result of a `System.Net.Sockets.SocketTaskExtensions.ReceiveMessageFromAsync(System.Net.Sockets.Socket,System.ArraySegment{System.Byte},System.Net.Sockets.SocketFlags,System.Net.EndPoint)` operation.</summary>
public struct SocketReceiveMessageFromResult {

  /// <summary>An `System.Net.Sockets.IPPacketInformation` holding address and interface information.</summary>
  public IPPacketInformation PacketInformation;

  /// <summary>The number of bytes received. If the `System.Net.Sockets.SocketTaskExtensions.ReceiveMessageFromAsync(System.Net.Sockets.Socket,System.ArraySegment{System.Byte},System.Net.Sockets.SocketFlags,System.Net.EndPoint)` operation is unsuccessful, this value will be 0.</summary>
  public int ReceivedBytes;

  /// <summary>The source `System.Net.EndPoint`.</summary>
  public EndPoint RemoteEndPoint;

  /// <summary>A bitwise combination of the `System.Net.Sockets.SocketFlags` values for the received packet.</summary>
  public SocketFlags SocketFlags;
}
