using System.Net.NetworkInformation;

/// <summary>Provides data for the `System.Net.NetworkInformation.Ping.PingCompleted` event.</summary>
public class PingCompletedEventArgs : AsyncCompletedEventArgs {

  /// <summary>Gets an object that contains data that describes an attempt to send an Internet Control Message Protocol (ICMP) echo request message and receive a corresponding ICMP echo reply message.</summary>
  /// <returns>A `System.Net.NetworkInformation.PingReply` object that describes the results of the ICMP echo request.</returns>
  public PingReply Reply { get; }
}
