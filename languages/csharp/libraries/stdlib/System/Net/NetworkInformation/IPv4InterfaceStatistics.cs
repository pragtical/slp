using System.Net.NetworkInformation;

/// <summary>Provides statistical data for a network interface on the local computer.</summary>
public class IPv4InterfaceStatistics {

  /// <summary>Gets the number of bytes that were received on the interface.</summary>
  /// <returns>An `System.Int64` value that specifies the total number of bytes that were received on the interface.</returns>
  public long BytesReceived { get; }

  /// <summary>Gets the number of bytes that were sent on the interface.</summary>
  /// <returns>An `System.Int64` value that specifies the total number of bytes that were transmitted on the interface.</returns>
  public long BytesSent { get; }

  /// <summary>Gets the number of incoming packets that were discarded.</summary>
  /// <returns>An `System.Int64` value that specifies the total number of discarded incoming packets.</returns>
  public long IncomingPacketsDiscarded { get; }

  /// <summary>Gets the number of incoming packets with errors.</summary>
  /// <returns>An `System.Int64` value that specifies the total number of incoming packets with errors.</returns>
  public long IncomingPacketsWithErrors { get; }

  /// <summary>Gets the number of incoming packets with an unknown protocol that were received on the interface.</summary>
  /// <returns>An `System.Int64` value that specifies the total number of incoming packets with an unknown protocol.</returns>
  public long IncomingUnknownProtocolPackets { get; }

  /// <summary>Gets the number of non-unicast packets that were received on the interface.</summary>
  /// <returns>An `System.Int64` value that specifies the total number of non-unicast packets that were received on the interface.</returns>
  public long NonUnicastPacketsReceived { get; }

  /// <summary>Gets the number of non-unicast packets that were sent on the interface.</summary>
  /// <returns>An `System.Int64` value that specifies the total number of non-unicast packets that were sent on the interface.</returns>
  public long NonUnicastPacketsSent { get; }

  /// <summary>Gets the number of outgoing packets that were discarded.</summary>
  /// <returns>An `System.Int64` value that specifies the total number of discarded outgoing packets.</returns>
  public long OutgoingPacketsDiscarded { get; }

  /// <summary>Gets the number of outgoing packets with errors.</summary>
  /// <returns>An `System.Int64` value that specifies the total number of outgoing packets with errors.</returns>
  public long OutgoingPacketsWithErrors { get; }

  /// <summary>Gets the length of the output queue.</summary>
  /// <returns>An `System.Int64` value that specifies the maximum length of the output queue in packets.</returns>
  public long OutputQueueLength { get; }

  /// <summary>Gets the number of unicast packets that were received on the interface.</summary>
  /// <returns>An `System.Int64` value that specifies the total number of unicast packets that were received on the interface.</returns>
  public long UnicastPacketsReceived { get; }

  /// <summary>Gets the number of unicast packets that were sent on the interface.</summary>
  /// <returns>An `System.Int64` value that specifies the total number of unicast packets that were sent on the interface.</returns>
  public long UnicastPacketsSent { get; }
}
