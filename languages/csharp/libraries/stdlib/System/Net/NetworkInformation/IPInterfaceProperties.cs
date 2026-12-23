using System.Net.NetworkInformation;

/// <summary>Provides information about network interfaces that support Internet Protocol version 4 (IPv4) or Internet Protocol version 6 (IPv6).</summary>
public class IPInterfaceProperties {

  /// <summary>Gets the anycast IP addresses assigned to this interface.</summary>
  /// <returns>An `System.Net.NetworkInformation.IPAddressInformationCollection` that contains the anycast addresses for this interface.</returns>
  public IPAddressInformationCollection AnycastAddresses { get; }

  /// <summary>Gets the addresses of Dynamic Host Configuration Protocol (DHCP) servers for this interface.</summary>
  /// <returns>An `System.Net.NetworkInformation.IPAddressCollection` that contains the address information for DHCP servers, or an empty array if no servers are found.</returns>
  public IPAddressCollection DhcpServerAddresses { get; }

  /// <summary>Gets the addresses of Domain Name System (DNS) servers for this interface.</summary>
  /// <returns>A `System.Net.NetworkInformation.IPAddressCollection` that contains the DNS server addresses.</returns>
  public IPAddressCollection DnsAddresses { get; }

  /// <summary>Gets the Domain Name System (DNS) suffix associated with this interface.</summary>
  /// <returns>A `System.String` that contains the DNS suffix for this interface, or `System.String.Empty` if there is no DNS suffix for the interface.</returns>
  public string DnsSuffix { get; }

  /// <summary>Gets the IPv4 network gateway addresses for this interface.</summary>
  /// <returns>An `System.Net.NetworkInformation.GatewayIPAddressInformationCollection` that contains the address information for network gateways, or an empty array if no gateways are found.</returns>
  public GatewayIPAddressInformationCollection GatewayAddresses { get; }

  /// <summary>Gets a `System.Boolean` value that indicates whether NetBt is configured to use DNS name resolution on this interface.</summary>
  /// <returns>`true` if NetBt is configured to use DNS name resolution on this interface; otherwise, `false`.</returns>
  public bool IsDnsEnabled { get; }

  /// <summary>Gets a `System.Boolean` value that indicates whether this interface is configured to automatically register its IP address information with the Domain Name System (DNS).</summary>
  /// <returns>`true` if this interface is configured to automatically register a mapping between its dynamic IP address and static domain names; otherwise, `false`.</returns>
  public bool IsDynamicDnsEnabled { get; }

  /// <summary>Gets the multicast addresses assigned to this interface.</summary>
  /// <returns>An `System.Net.NetworkInformation.MulticastIPAddressInformationCollection` that contains the multicast addresses for this interface.</returns>
  public MulticastIPAddressInformationCollection MulticastAddresses { get; }

  /// <summary>Gets the unicast addresses assigned to this interface.</summary>
  /// <returns>An `System.Net.NetworkInformation.UnicastIPAddressInformationCollection` that contains the unicast addresses for this interface.</returns>
  public UnicastIPAddressInformationCollection UnicastAddresses { get; }

  /// <summary>Gets the addresses of Windows Internet Name Service (WINS) servers.</summary>
  /// <returns>An `System.Net.NetworkInformation.IPAddressCollection` that contains the address information for WINS servers, or an empty array if no servers are found.</returns>
  public IPAddressCollection WinsServersAddresses { get; }

  /// <summary>Provides Internet Protocol version 4 (IPv4) configuration data for this network interface.</summary>
  /// <exception cref="T:System.Net.NetworkInformation.NetworkInformationException">The interface does not support the IPv4 protocol.</exception>
  /// <returns>An `System.Net.NetworkInformation.IPv4InterfaceProperties` object that contains IPv4 configuration data.</returns>
  public IPv4InterfaceProperties GetIPv4Properties();

  /// <summary>Provides Internet Protocol version 6 (IPv6) configuration data for this network interface.</summary>
  /// <exception cref="T:System.Net.NetworkInformation.NetworkInformationException">The interface does not support the IPv6 protocol.</exception>
  /// <returns>An `System.Net.NetworkInformation.IPv6InterfaceProperties` object that contains IPv6 configuration data.</returns>
  public IPv6InterfaceProperties GetIPv6Properties();
}
