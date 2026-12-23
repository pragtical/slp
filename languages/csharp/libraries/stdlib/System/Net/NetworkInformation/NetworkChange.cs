using System.Net.NetworkInformation;

/// <summary>Allows applications to receive notification when the Internet Protocol (IP) address of a network interface, also called a network card or adapter, changes.</summary>
public class NetworkChange {

  /// <summary>Access the `bool` property `NetworkChange.IsSupported`.</summary>
  public static bool IsSupported { get; }

  /// <summary>Occurs when the IP address of a network interface changes.</summary>
  public static event NetworkAddressChangedEventHandler NetworkAddressChanged;

  /// <summary>Occurs when the availability of the network changes.</summary>
  public static event NetworkAvailabilityChangedEventHandler NetworkAvailabilityChanged;

  /// <summary>Initializes a new instance of the `System.Net.NetworkInformation.NetworkChange` class.</summary>
  public NetworkChange();

  /// <summary>Registers a network change instance to receive network change events.</summary>
  /// <param name="nc">The instance to register.</param>
  public static void RegisterNetworkChange(NetworkChange nc);
}
