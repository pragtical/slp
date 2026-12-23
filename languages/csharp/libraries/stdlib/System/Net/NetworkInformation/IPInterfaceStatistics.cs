using System.Net.NetworkInformation;

/// <summary>Provides Internet Protocol (IP) statistical data for an network interface on the local computer.</summary>
public class IPInterfaceStatistics {

  /// <summary>Gets the number of bytes that were received on the interface.</summary>
  /// <returns>The total number of bytes that were received on the interface.</returns>
  public long BytesReceived { get; }

  /// <summary>Gets the number of bytes that were sent on the interface.</summary>
  /// <returns>The total number of bytes that were sent on the interface.</returns>
  public long BytesSent { get; }

  /// <summary>Gets the number of incoming packets that were discarded.</summary>
  /// <returns>The total number of incoming packets that were discarded.</returns>
  public long IncomingPacketsDiscarded { get; }

  /// <summary>Gets the number of incoming packets with errors.</summary>
  /// <returns>The total number of incoming packets with errors.</returns>
  public long IncomingPacketsWithErrors { get; }

  /// <summary>Gets the number of incoming packets with an unknown protocol that were received on the interface.</summary>
  /// <returns>The total number of incoming packets with an unknown protocol that were received on the interface.</returns>
  public long IncomingUnknownProtocolPackets { get; }

  /// <summary>Gets the number of non-unicast packets that were received on the interface.</summary>
  /// <returns>The total number of incoming non-unicast packets received on the interface.</returns>
  public long NonUnicastPacketsReceived { get; }

  /// <summary>Gets the number of non-unicast packets that were sent on the interface.</summary>
  /// <returns>The total number of non-unicast packets that were sent on the interface.</returns>
  public long NonUnicastPacketsSent { get; }

  /// <summary>Gets the number of outgoing packets that were discarded.</summary>
  /// <returns>The total number of outgoing packets that were discarded.</returns>
  public long OutgoingPacketsDiscarded { get; }

  /// <summary>Gets the number of outgoing packets with errors.</summary>
  /// <returns>The total number of outgoing packets with errors.</returns>
  public long OutgoingPacketsWithErrors { get; }

  /// <summary>Gets the length of the output queue.</summary>
  /// <returns>The total number of packets in the output queue.</returns>
  public long OutputQueueLength { get; }

  /// <summary>Gets the number of unicast packets that were received on the interface.</summary>
  /// <returns>The total number of unicast packets that were received on the interface.</returns>
  public long UnicastPacketsReceived { get; }

  /// <summary>Gets the number of unicast packets that were sent on the interface.</summary>
  /// <returns>The total number of unicast packets that were sent on the interface.</returns>
  public long UnicastPacketsSent { get; }
}
