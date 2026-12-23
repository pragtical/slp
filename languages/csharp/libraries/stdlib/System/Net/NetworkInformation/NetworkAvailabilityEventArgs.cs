using System.Net.NetworkInformation;

/// <summary>Provides data for the `System.Net.NetworkInformation.NetworkChange.NetworkAvailabilityChanged` event.</summary>
public class NetworkAvailabilityEventArgs : EventArgs {

  /// <summary>Gets the current status of the network connection.</summary>
  /// <returns>`true` if the network is available; otherwise, `false`.</returns>
  public bool IsAvailable { get; }
}
