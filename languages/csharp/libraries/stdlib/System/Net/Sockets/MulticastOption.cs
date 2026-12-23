using System.Net.Sockets;

/// <summary>Contains `System.Net.IPAddress` values used to join and drop multicast groups.</summary>
public class MulticastOption {

  /// <summary>Gets or sets the IP address of a multicast group.</summary>
  /// <exception cref="T:System.ArgumentNullException">.NET 5 and later versions: The value to set is `null`.</exception>
  /// <returns>The IP address of a multicast group.</returns>
  public IPAddress Group { get; set; }

  /// <summary>Gets or sets the index of the interface that's used to send and receive multicast packets.</summary>
  /// <returns>The index of a `System.Net.NetworkInformation.NetworkInterface` array element.</returns>
  public int InterfaceIndex { get; set; }

  /// <summary>Gets or sets the local address associated with a multicast group.</summary>
  /// <returns>The local address associated with a multicast group.</returns>
  public IPAddress LocalAddress { get; set; }

  /// <summary>Initializes a new version of the `System.Net.Sockets.MulticastOption` class for the specified IP multicast group.</summary>
  /// <param name="group">The IP address of the multicast group.</param>
  /// <exception cref="T:System.ArgumentNullException">`group` is `null`.</exception>
  public MulticastOption(IPAddress group);

  /// <summary>Initializes a new instance of the `System.Net.Sockets.MulticastOption` class with the specified IP multicast group address and interface index.</summary>
  /// <param name="group">The IP address of the multicast group.</param>
  /// <param name="interfaceIndex">The index of the interface that's used to send and receive multicast packets.</param>
  public MulticastOption(IPAddress group, int interfaceIndex);

  /// <summary>Initializes a new instance of the `System.Net.Sockets.MulticastOption` class with the specified IP multicast group address and local IP address associated with a network interface.</summary>
  /// <param name="group">The group IP address.</param>
  /// <param name="mcint">The local IP address.</param>
  /// <exception cref="T:System.ArgumentNullException">`group` is `null`. -or- `mcint` is `null`.</exception>
  public MulticastOption(IPAddress group, IPAddress mcint);
}
