using System.Net.NetworkInformation;

/// <summary>Provides information about network interfaces that support Internet Protocol version 4 (IPv4).</summary>
public class IPv4InterfaceProperties {

  /// <summary>Gets the index of the network interface associated with the Internet Protocol version 4 (IPv4) address.</summary>
  /// <returns>An `System.Int32` that contains the index of the IPv4 interface.</returns>
  public int Index { get; }

  /// <summary>Gets a `System.Boolean` value that indicates whether this interface has an automatic private IP addressing (APIPA) address.</summary>
  /// <returns>`true` if the interface uses an APIPA address; otherwise, `false`.</returns>
  public bool IsAutomaticPrivateAddressingActive { get; }

  /// <summary>Gets a `System.Boolean` value that indicates whether this interface has automatic private IP addressing (APIPA) enabled.</summary>
  /// <returns>`true` if the interface uses APIPA; otherwise, `false`.</returns>
  public bool IsAutomaticPrivateAddressingEnabled { get; }

  /// <summary>Gets a `System.Boolean` value that indicates whether the interface is configured to use a Dynamic Host Configuration Protocol (DHCP) server to obtain an IP address.</summary>
  /// <returns>`true` if the interface is configured to obtain an IP address from a DHCP server; otherwise, `false`.</returns>
  public bool IsDhcpEnabled { get; }

  /// <summary>Gets a `System.Boolean` value that indicates whether this interface can forward (route) packets.</summary>
  /// <returns>`true` if this interface routes packets; otherwise `false`.</returns>
  public bool IsForwardingEnabled { get; }

  /// <summary>Gets the maximum transmission unit (MTU) for this network interface.</summary>
  /// <returns>An `System.Int64` value that specifies the MTU.</returns>
  public int Mtu { get; }

  /// <summary>Gets a `System.Boolean` value that indicates whether an interface uses Windows Internet Name Service (WINS).</summary>
  /// <returns>`true` if the interface uses WINS; otherwise, `false`.</returns>
  public bool UsesWins { get; }
}
