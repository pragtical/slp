using System.Net.NetworkInformation;

/// <summary>Provides information about the status and data resulting from a `erload:System.Net.NetworkInformation.Ping.Send` or `erload:System.Net.NetworkInformation.Ping.SendAsync` operation.</summary>
public class PingReply {

  /// <summary>Gets the address of the host that sends the Internet Control Message Protocol (ICMP) echo reply.</summary>
  /// <returns>An `System.Net.IPAddress` containing the destination for the ICMP echo message.</returns>
  public IPAddress Address { get; }

  /// <summary>Gets the buffer of data received in an Internet Control Message Protocol (ICMP) echo reply message.</summary>
  /// <returns>A `System.Byte` array containing the data received in an ICMP echo reply message, or an empty array, if no reply was received.</returns>
  public byte[] Buffer { get; }

  /// <summary>Gets the options used to transmit the reply to an Internet Control Message Protocol (ICMP) echo request.</summary>
  /// <returns>A `System.Net.NetworkInformation.PingOptions` object that contains the Time to Live (TTL) and the fragmentation directive used for transmitting the reply if `System.Net.NetworkInformation.PingReply.Status` is `System.Net.NetworkInformation.IPStatus.Success`; otherwise, `null`.</returns>
  public PingOptions Options { get; }

  /// <summary>Gets the number of milliseconds taken to send an Internet Control Message Protocol (ICMP) echo request and receive the corresponding ICMP echo reply message.</summary>
  /// <returns>An `System.Int64` that specifies the round trip time, in milliseconds.</returns>
  public long RoundtripTime { get; }

  /// <summary>Gets the status of an attempt to send an Internet Control Message Protocol (ICMP) echo request and receive the corresponding ICMP echo reply message.</summary>
  /// <returns>An `System.Net.NetworkInformation.IPStatus` value indicating the result of the request.</returns>
  public IPStatus Status { get; }
}
