using System.Net.Sockets;

/// <summary>Contains option values for joining an IPv6 multicast group.</summary>
public class IPv6MulticastOption {

  /// <summary>Gets or sets the IP address of a multicast group.</summary>
  /// <exception cref="T:System.ArgumentNullException">The value to set is `null`.</exception>
  /// <returns>An `System.Net.IPAddress` that contains the Internet address of a multicast group.</returns>
  public IPAddress Group { get; set; }

  /// <summary>Gets or sets the interface index that is associated with a multicast group.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value that is specified for a set operation is less than 0 or greater than 0x00000000FFFFFFFF.</exception>
  /// <returns>A `System.UInt64` value that specifies the address of the interface.</returns>
  public long InterfaceIndex { get; set; }

  /// <summary>Initializes a new version of the `System.Net.Sockets.IPv6MulticastOption` class for the specified IP multicast group.</summary>
  /// <param name="group">The `System.Net.IPAddress` of the multicast group.</param>
  /// <exception cref="T:System.ArgumentNullException">`group` is `null`.</exception>
  public IPv6MulticastOption(IPAddress group);

  /// <summary>Initializes a new instance of the `System.Net.Sockets.IPv6MulticastOption` class with the specified IP multicast group and the local interface address.</summary>
  /// <param name="group">The group `System.Net.IPAddress`.</param>
  /// <param name="ifindex">The local interface address.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`ifindex` is less than 0. -or- `ifindex` is greater than 0x00000000FFFFFFFF.</exception>
  /// <exception cref="T:System.ArgumentNullException">`group` is `null`.</exception>
  public IPv6MulticastOption(IPAddress group, long ifindex);
}
