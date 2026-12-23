using System.Net.NetworkInformation;

/// <summary>Provides information about a network interface's unicast address.</summary>
public class UnicastIPAddressInformation : IPAddressInformation {

  /// <summary>Gets the number of seconds remaining during which this address is the preferred address.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">This property is not valid on computers running operating systems earlier than Windows XP.</exception>
  /// <returns>An `System.Int64` value that specifies the number of seconds left for this address to remain preferred.</returns>
  public long AddressPreferredLifetime { get; }

  /// <summary>Gets the number of seconds remaining during which this address is valid.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">This property is not valid on computers running operating systems earlier than Windows XP.</exception>
  /// <returns>An `System.Int64` value that specifies the number of seconds left for this address to remain assigned.</returns>
  public long AddressValidLifetime { get; }

  /// <summary>Specifies the amount of time remaining on the Dynamic Host Configuration Protocol (DHCP) lease for this IP address.</summary>
  /// <returns>An `System.Int64` value that contains the number of seconds remaining before the computer must release the `System.Net.IPAddress` instance.</returns>
  public long DhcpLeaseLifetime { get; }

  /// <summary>Gets a value that indicates the state of the duplicate address detection algorithm.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">This property is not valid on computers running operating systems earlier than Windows XP.</exception>
  /// <returns>One of the `System.Net.NetworkInformation.DuplicateAddressDetectionState` values that indicates the progress of the algorithm in determining the uniqueness of this IP address.</returns>
  public DuplicateAddressDetectionState DuplicateAddressDetectionState { get; }

  /// <summary>Gets the IPv4 mask.</summary>
  /// <returns>An `System.Net.IPAddress` object that contains the IPv4 mask.</returns>
  public IPAddress IPv4Mask { get; }

  /// <summary>Gets the length, in bits, of the prefix or network part of the IP address.</summary>
  /// <returns>The length, in bits, of the prefix or network part of the IP address.</returns>
  public int PrefixLength { get; }

  /// <summary>Gets a value that identifies the source of a unicast Internet Protocol (IP) address prefix.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">This property is not valid on computers running operating systems earlier than Windows XP.</exception>
  /// <returns>One of the `System.Net.NetworkInformation.PrefixOrigin` values that identifies how the prefix information was obtained.</returns>
  public PrefixOrigin PrefixOrigin { get; }

  /// <summary>Gets a value that identifies the source of a unicast Internet Protocol (IP) address suffix.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">This property is not valid on computers running operating systems earlier than Windows XP.</exception>
  /// <returns>One of the `System.Net.NetworkInformation.SuffixOrigin` values that identifies how the suffix information was obtained.</returns>
  public SuffixOrigin SuffixOrigin { get; }
}
