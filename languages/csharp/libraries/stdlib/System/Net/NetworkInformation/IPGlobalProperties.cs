using System.Net.NetworkInformation;

/// <summary>Provides information about the network connectivity of the local computer.</summary>
public class IPGlobalProperties {

  /// <summary>Gets the Dynamic Host Configuration Protocol (DHCP) scope name.</summary>
  /// <exception cref="T:System.Net.NetworkInformation.NetworkInformationException">A Win32 function call failed.</exception>
  /// <returns>A `System.String` instance that contains the computer's DHCP scope name.</returns>
  public string DhcpScopeName { get; }

  /// <summary>Gets the domain in which the local computer is registered.</summary>
  /// <exception cref="T:System.Net.NetworkInformation.NetworkInformationException">A Win32 function call failed.</exception>
  /// <returns>A `System.String` instance that contains the computer's domain name. If the computer does not belong to a domain, returns `System.String.Empty`.</returns>
  public string DomainName { get; }

  /// <summary>Gets the host name for the local computer.</summary>
  /// <exception cref="T:System.Net.NetworkInformation.NetworkInformationException">A Win32 function call failed.</exception>
  /// <returns>A `System.String` instance that contains the computer's NetBIOS name.</returns>
  public string HostName { get; }

  /// <summary>Gets a `System.Boolean` value that specifies whether the local computer is acting as a Windows Internet Name Service (WINS) proxy.</summary>
  /// <exception cref="T:System.Net.NetworkInformation.NetworkInformationException">A Win32 function call failed.</exception>
  /// <returns>`true` if the local computer is a WINS proxy; otherwise, `false`.</returns>
  public bool IsWinsProxy { get; }

  /// <summary>Gets the Network Basic Input/Output System (NetBIOS) node type of the local computer.</summary>
  /// <exception cref="T:System.Net.NetworkInformation.NetworkInformationException">A Win32 function call failed.</exception>
  /// <returns>A `System.Net.NetworkInformation.NetBiosNodeType` value.</returns>
  public NetBiosNodeType NodeType { get; }

  /// <summary>Begins an asynchronous request to retrieve the stable unicast IP address table on the local computer.</summary>
  /// <param name="callback">The `System.AsyncCallback` delegate.</param>
  /// <param name="state">An object that contains state information for this request.</param>
  /// <exception cref="T:System.NotImplementedException">This method is not implemented on the platform. This method uses the native `NotifyStableUnicastIpAddressTable` function that is supported on Windows Vista and later.</exception>
  /// <exception cref="T:System.ComponentModel.Win32Exception">The call to the native `NotifyStableUnicastIpAddressTable` function failed.</exception>
  /// <returns>An `System.IAsyncResult` that references the asynchronous request.</returns>
  public IAsyncResult BeginGetUnicastAddresses(AsyncCallback callback, object state);

  /// <summary>Ends a pending asynchronous request to retrieve the stable unicast IP address table on the local computer.</summary>
  /// <param name="asyncResult">An `System.IAsyncResult` that references the asynchronous request.</param>
  /// <exception cref="T:System.Net.NetworkInformation.NetworkInformationException">The call to the native `GetAdaptersAddresses` function failed.</exception>
  /// <exception cref="T:System.NotImplementedException">This method is not implemented on the platform. This method uses the native `NotifyStableUnicastIpAddressTable` function that is supported on Windows Vista and later.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have necessary `System.Net.NetworkInformation.NetworkInformationAccess.Read` permission.</exception>
  /// <returns>An `System.IAsyncResult` that stores state information and any user defined data for this asynchronous operation.</returns>
  public UnicastIPAddressInformationCollection EndGetUnicastAddresses(IAsyncResult asyncResult);

  /// <summary>Returns information about the Internet Protocol version 4 (IPv4) and IPv6 Transmission Control Protocol (TCP) connections on the local computer.</summary>
  /// <exception cref="T:System.Net.NetworkInformation.NetworkInformationException">The Win32 function `GetTcpTable` failed.</exception>
  /// <returns>A `System.Net.NetworkInformation.TcpConnectionInformation` array that contains objects that describe the active TCP connections, or an empty array if no active TCP connections are detected.</returns>
  public TcpConnectionInformation[] GetActiveTcpConnections();

  /// <summary>Returns endpoint information about the Internet Protocol version 4 (IPv4) and IPv6 Transmission Control Protocol (TCP) listeners on the local computer.</summary>
  /// <exception cref="T:System.Net.NetworkInformation.NetworkInformationException">The Win32 function `GetTcpTable` failed.</exception>
  /// <returns>A `System.Net.IPEndPoint` array that contains objects that describe the active TCP listeners, or an empty array, if no active TCP listeners are detected.</returns>
  public IPEndPoint[] GetActiveTcpListeners();

  /// <summary>Returns information about the Internet Protocol version 4 (IPv4) and IPv6 User Datagram Protocol (UDP) listeners on the local computer.</summary>
  /// <exception cref="T:System.Net.NetworkInformation.NetworkInformationException">The call to the Win32 function `GetUdpTable` failed.</exception>
  /// <returns>An `System.Net.IPEndPoint` array that contains objects that describe the UDP listeners, or an empty array if no UDP listeners are detected.</returns>
  public IPEndPoint[] GetActiveUdpListeners();

  /// <summary>Provides Internet Control Message Protocol (ICMP) version 4 statistical data for the local computer.</summary>
  /// <exception cref="T:System.Net.NetworkInformation.NetworkInformationException">The Win32 function `GetIcmpStatistics` failed.</exception>
  /// <returns>An `System.Net.NetworkInformation.IcmpV4Statistics` object that provides ICMP version 4 traffic statistics for the local computer.</returns>
  public IcmpV4Statistics GetIcmpV4Statistics();

  /// <summary>Provides Internet Control Message Protocol (ICMP) version 6 statistical data for the local computer.</summary>
  /// <exception cref="T:System.Net.NetworkInformation.NetworkInformationException">The Win32 function `GetIcmpStatisticsEx` failed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The local computer's operating system is not Windows XP or later.</exception>
  /// <returns>An `System.Net.NetworkInformation.IcmpV6Statistics` object that provides ICMP version 6 traffic statistics for the local computer.</returns>
  public IcmpV6Statistics GetIcmpV6Statistics();

  /// <summary>Gets an object that provides information about the local computer's network connectivity and traffic statistics.</summary>
  /// <returns>A `System.Net.NetworkInformation.IPGlobalProperties` object that contains information about the local computer.</returns>
  public static IPGlobalProperties GetIPGlobalProperties();

  /// <summary>Provides Internet Protocol version 4 (IPv4) statistical data for the local computer.</summary>
  /// <exception cref="T:System.Net.NetworkInformation.NetworkInformationException">The call to the Win32 function `GetIpStatistics` failed.</exception>
  /// <returns>An `System.Net.NetworkInformation.IPGlobalStatistics` object that provides IPv4 traffic statistics for the local computer.</returns>
  public IPGlobalStatistics GetIPv4GlobalStatistics();

  /// <summary>Provides Internet Protocol version 6 (IPv6) statistical data for the local computer.</summary>
  /// <exception cref="T:System.Net.NetworkInformation.NetworkInformationException">The call to the Win32 function `GetIpStatistics` failed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The local computer is not running an operating system that supports IPv6.</exception>
  /// <returns>An `System.Net.NetworkInformation.IPGlobalStatistics` object that provides IPv6 traffic statistics for the local computer.</returns>
  public IPGlobalStatistics GetIPv6GlobalStatistics();

  /// <summary>Provides Transmission Control Protocol/Internet Protocol version 4 (TCP/IPv4) statistical data for the local computer.</summary>
  /// <exception cref="T:System.Net.NetworkInformation.NetworkInformationException">The call to the Win32 function `GetTcpStatistics` failed.</exception>
  /// <returns>A `System.Net.NetworkInformation.TcpStatistics` object that provides TCP/IPv4 traffic statistics for the local computer.</returns>
  public TcpStatistics GetTcpIPv4Statistics();

  /// <summary>Provides Transmission Control Protocol/Internet Protocol version 6 (TCP/IPv6) statistical data for the local computer.</summary>
  /// <exception cref="T:System.Net.NetworkInformation.NetworkInformationException">The call to the Win32 function `GetTcpStatistics` failed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The local computer is not running an operating system that supports IPv6.</exception>
  /// <returns>A `System.Net.NetworkInformation.TcpStatistics` object that provides TCP/IPv6 traffic statistics for the local computer.</returns>
  public TcpStatistics GetTcpIPv6Statistics();

  /// <summary>Provides User Datagram Protocol/Internet Protocol version 4 (UDP/IPv4) statistical data for the local computer.</summary>
  /// <exception cref="T:System.Net.NetworkInformation.NetworkInformationException">The call to the Win32 function GetUdpStatistics failed.</exception>
  /// <returns>A `System.Net.NetworkInformation.UdpStatistics` object that provides UDP/IPv4 traffic statistics for the local computer.</returns>
  public UdpStatistics GetUdpIPv4Statistics();

  /// <summary>Provides User Datagram Protocol/Internet Protocol version 6 (UDP/IPv6) statistical data for the local computer.</summary>
  /// <exception cref="T:System.Net.NetworkInformation.NetworkInformationException">The call to the Win32 function `GetUdpStatistics` failed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The local computer is not running an operating system that supports IPv6.</exception>
  /// <returns>A `System.Net.NetworkInformation.UdpStatistics` object that provides UDP/IPv6 traffic statistics for the local computer.</returns>
  public UdpStatistics GetUdpIPv6Statistics();

  /// <summary>Retrieves the stable unicast IP address table on the local computer.</summary>
  /// <exception cref="T:System.Net.NetworkInformation.NetworkInformationException">The call to the native `GetAdaptersAddresses` function failed.</exception>
  /// <exception cref="T:System.NotImplementedException">This method is not implemented on the platform. This method uses the native `NotifyStableUnicastIpAddressTable` function that is supported on Windows Vista and later.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have necessary `System.Net.NetworkInformation.NetworkInformationAccess.Read` permission.</exception>
  /// <exception cref="T:System.ComponentModel.Win32Exception">The call to the native `NotifyStableUnicastIpAddressTable` function failed.</exception>
  /// <returns>A `System.Net.NetworkInformation.UnicastIPAddressInformationCollection` that contains a list of stable unicast IP addresses on the local computer.</returns>
  public UnicastIPAddressInformationCollection GetUnicastAddresses();

  /// <summary>Retrieves the stable unicast IP address table on the local computer as an asynchronous operation.</summary>
  /// <exception cref="T:System.Net.NetworkInformation.NetworkInformationException">The call to the native `GetAdaptersAddresses` function failed.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have necessary `System.Net.NetworkInformation.NetworkInformationAccess.Read` permission.</exception>
  /// <exception cref="T:System.ComponentModel.Win32Exception">The call to the native `NotifyStableUnicastIpAddressTable` function failed.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<UnicastIPAddressInformationCollection> GetUnicastAddressesAsync();
}
