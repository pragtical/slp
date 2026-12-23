using System.Net.NetworkInformation;

/// <summary>Represents the IP address of the network gateway. This class cannot be instantiated.</summary>
public class GatewayIPAddressInformation {

  /// <summary>Gets the IP address of the gateway.</summary>
  /// <returns>An `System.Net.IPAddress` object that contains the IP address of the gateway.</returns>
  public IPAddress Address { get; }
}
