using System.Net.NetworkInformation;

/// <summary>Provides configuration and statistical information for a network interface.</summary>
public class NetworkInterface {

  /// <summary>Gets the description of the interface.</summary>
  /// <returns>A `System.String` that describes this interface.</returns>
  public string Description { get; }

  /// <summary>Gets the identifier of the network adapter.</summary>
  /// <returns>A `System.String` that contains the identifier.</returns>
  public string Id { get; }

  /// <summary>Gets the index of the IPv6 loopback interface.</summary>
  /// <returns>The index for the IPv6 loopback interface.</returns>
  public static int IPv6LoopbackInterfaceIndex { get; }

  /// <summary>Gets a `System.Boolean` value that indicates whether the network interface is set to only receive data packets.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">This property is not valid on computers running operating systems earlier than Windows XP.</exception>
  /// <returns>`true` if the interface only receives network traffic; otherwise, `false`.</returns>
  public bool IsReceiveOnly { get; }

  /// <summary>Gets the index of the IPv4 loopback interface.</summary>
  /// <exception cref="T:System.Net.NetworkInformation.NetworkInformationException">This property is not valid on computers running only Ipv6.</exception>
  /// <returns>A `System.Int32` that contains the index for the IPv4 loopback interface.</returns>
  public static int LoopbackInterfaceIndex { get; }

  /// <summary>Gets the name of the network adapter.</summary>
  /// <returns>A `System.String` that contains the adapter name.</returns>
  public string Name { get; }

  /// <summary>Gets the interface type.</summary>
  /// <returns>An `System.Net.NetworkInformation.NetworkInterfaceType` value that specifies the network interface type.</returns>
  public NetworkInterfaceType NetworkInterfaceType { get; }

  /// <summary>Gets the current operational state of the network connection.</summary>
  /// <returns>One of the `System.Net.NetworkInformation.OperationalStatus` values.</returns>
  public OperationalStatus OperationalStatus { get; }

  /// <summary>Gets the speed of the network interface.</summary>
  /// <returns>A `System.Int64` value that specifies the speed in bits per second.</returns>
  public long Speed { get; }

  /// <summary>Gets a `System.Boolean` value that indicates whether the network interface is enabled to receive multicast packets.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">This property is not valid on computers running operating systems earlier than Windows XP.</exception>
  /// <returns>`true` if the interface receives multicast packets; otherwise, `false`.</returns>
  public bool SupportsMulticast { get; }

  /// <summary>Returns objects that describe the network interfaces on the local computer.</summary>
  /// <exception cref="T:System.Net.NetworkInformation.NetworkInformationException">A Windows system function call failed.</exception>
  /// <returns>A `System.Net.NetworkInformation.NetworkInterface` array that contains objects that describe the available network interfaces, or an empty array if no interfaces are detected.</returns>
  public static NetworkInterface[] GetAllNetworkInterfaces();

  /// <summary>Returns an object that describes the configuration of this network interface.</summary>
  /// <returns>An `System.Net.NetworkInformation.IPInterfaceProperties` object that describes this network interface.</returns>
  public IPInterfaceProperties GetIPProperties();

  /// <summary>Gets the IP statistics for this `System.Net.NetworkInformation.NetworkInterface` instance.</summary>
  /// <returns>The IP statistics.</returns>
  public IPInterfaceStatistics GetIPStatistics();

  /// <summary>Gets the IPv4 statistics for this `System.Net.NetworkInformation.NetworkInterface` instance.</summary>
  /// <returns>An `System.Net.NetworkInformation.IPv4InterfaceStatistics` object.</returns>
  public IPv4InterfaceStatistics GetIPv4Statistics();

  /// <summary>Indicates whether any network connection is available.</summary>
  /// <returns>`true` if a network connection is available; otherwise, `false`.</returns>
  public static bool GetIsNetworkAvailable();

  /// <summary>Returns the Media Access Control (MAC) or physical address for this adapter.</summary>
  /// <returns>A `System.Net.NetworkInformation.PhysicalAddress` object that contains the physical address.</returns>
  public PhysicalAddress GetPhysicalAddress();

  /// <summary>Gets a `System.Boolean` value that indicates whether the interface supports the specified protocol.</summary>
  /// <param name="networkInterfaceComponent">A `System.Net.NetworkInformation.NetworkInterfaceComponent` value.</param>
  /// <returns>`true` if the specified protocol is supported; otherwise, `false`.</returns>
  public bool Supports(NetworkInterfaceComponent networkInterfaceComponent);
}
