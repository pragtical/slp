using System.Net.Sockets;

/// <summary>Presents the packet information from a call to `System.Net.Sockets.Socket.ReceiveMessageFrom(System.Byte[],System.Int32,System.Int32,System.Net.Sockets.SocketFlags@,System.Net.EndPoint@,System.Net.Sockets.IPPacketInformation@)` or `System.Net.Sockets.Socket.EndReceiveMessageFrom(System.IAsyncResult,System.Net.Sockets.SocketFlags@,System.Net.EndPoint@,System.Net.Sockets.IPPacketInformation@)`.</summary>
public struct IPPacketInformation {

  /// <summary>Gets the origin information of the packet that was received as a result of calling the `System.Net.Sockets.Socket.ReceiveMessageFrom(System.Byte[],System.Int32,System.Int32,System.Net.Sockets.SocketFlags@,System.Net.EndPoint@,System.Net.Sockets.IPPacketInformation@)` method or `System.Net.Sockets.Socket.EndReceiveMessageFrom(System.IAsyncResult,System.Net.Sockets.SocketFlags@,System.Net.EndPoint@,System.Net.Sockets.IPPacketInformation@)` method.</summary>
  /// <returns>An `System.Net.IPAddress` that indicates the origin information of the packet that was received as a result of calling the `System.Net.Sockets.Socket.ReceiveMessageFrom(System.Byte[],System.Int32,System.Int32,System.Net.Sockets.SocketFlags@,System.Net.EndPoint@,System.Net.Sockets.IPPacketInformation@)` method or `System.Net.Sockets.Socket.EndReceiveMessageFrom(System.IAsyncResult,System.Net.Sockets.SocketFlags@,System.Net.EndPoint@,System.Net.Sockets.IPPacketInformation@)` method. For packets that were sent from a unicast address, the `System.Net.Sockets.IPPacketInformation.Address` property will return the `System.Net.IPAddress` of the sender; for multicast or broadcast packets, the `System.Net.Sockets.IPPacketInformation.Address` property will return the multicast or broadcast `System.Net.IPAddress`.</returns>
  public IPAddress Address { get; }

  /// <summary>Gets the network interface information that is associated with a call to `System.Net.Sockets.Socket.ReceiveMessageFrom(System.Byte[],System.Int32,System.Int32,System.Net.Sockets.SocketFlags@,System.Net.EndPoint@,System.Net.Sockets.IPPacketInformation@)` or `System.Net.Sockets.Socket.EndReceiveMessageFrom(System.IAsyncResult,System.Net.Sockets.SocketFlags@,System.Net.EndPoint@,System.Net.Sockets.IPPacketInformation@)`.</summary>
  /// <returns>An `System.Int32` value, which represents the index of the network interface. You can use this index with `System.Net.NetworkInformation.NetworkInterface.GetAllNetworkInterfaces` to get more information about the relevant interface.</returns>
  public int Interface { get; }

  /// <summary>Indicates whether the current instance is equal to another instance of the same type.</summary>
  /// <param name="other">An instance to compare with this instance.</param>
  /// <returns>`true` if the current instance is equal to the other instance; otherwise, `false`.</returns>
  public bool Equals(IPPacketInformation other);

  /// <summary>Returns a value that indicates whether this instance is equal to a specified object.</summary>
  /// <param name="comparand">The object to compare with this instance.</param>
  /// <returns>`true` if `comparand` is an instance of `System.Net.Sockets.IPPacketInformation` and equals the value of the instance; otherwise, `false`.</returns>
  public bool Equals(object comparand);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>An Int32 hash code.</returns>
  public int GetHashCode();
}
