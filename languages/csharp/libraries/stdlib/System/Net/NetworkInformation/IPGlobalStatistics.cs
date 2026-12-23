using System.Net.NetworkInformation;

/// <summary>Provides Internet Protocol (IP) statistical data.</summary>
public class IPGlobalStatistics {

  /// <summary>Gets the default time-to-live (TTL) value for Internet Protocol (IP) packets.</summary>
  /// <returns>An `System.Int64` value that specifies the TTL.</returns>
  public int DefaultTtl { get; }

  /// <summary>Gets a `System.Boolean` value that specifies whether Internet Protocol (IP) packet forwarding is enabled.</summary>
  /// <returns>A `System.Boolean` value that specifies whether packet forwarding is enabled.</returns>
  public bool ForwardingEnabled { get; }

  /// <summary>Gets the number of network interfaces.</summary>
  /// <returns>An `System.Int64` value containing the number of network interfaces for the address family used to obtain this `System.Net.NetworkInformation.IPGlobalStatistics` instance.</returns>
  public int NumberOfInterfaces { get; }

  /// <summary>Gets the number of Internet Protocol (IP) addresses assigned to the local computer.</summary>
  /// <returns>An `System.Int64` value that indicates the number of IP addresses assigned to the address family (Internet Protocol version 4 or Internet Protocol version 6) described by this object.</returns>
  public int NumberOfIPAddresses { get; }

  /// <summary>Gets the number of routes in the Internet Protocol (IP) routing table.</summary>
  /// <returns>An `System.Int64` value that specifies the total number of routes in the routing table.</returns>
  public int NumberOfRoutes { get; }

  /// <summary>Gets the number of outbound Internet Protocol (IP) packets.</summary>
  /// <returns>An `System.Int64` value that specifies the total number of outgoing packets.</returns>
  public long OutputPacketRequests { get; }

  /// <summary>Gets the number of routes that have been discarded from the routing table.</summary>
  /// <returns>An `System.Int64` value that specifies the total number of valid routes that have been discarded.</returns>
  public long OutputPacketRoutingDiscards { get; }

  /// <summary>Gets the number of transmitted Internet Protocol (IP) packets that have been discarded.</summary>
  /// <returns>An `System.Int64` value that specifies the total number of outgoing packets that have been discarded.</returns>
  public long OutputPacketsDiscarded { get; }

  /// <summary>Gets the number of Internet Protocol (IP) packets for which the local computer could not determine a route to the destination address.</summary>
  /// <returns>An `System.Int64` value that specifies the number of packets that could not be sent because a route could not be found.</returns>
  public long OutputPacketsWithNoRoute { get; }

  /// <summary>Gets the number of Internet Protocol (IP) packets that could not be fragmented.</summary>
  /// <returns>An `System.Int64` value that specifies the total number of packets that required fragmentation but had the "Don't Fragment" bit set.</returns>
  public long PacketFragmentFailures { get; }

  /// <summary>Gets the number of Internet Protocol (IP) packets that required reassembly.</summary>
  /// <returns>An `System.Int64` value that specifies the total number of packet reassemblies required.</returns>
  public long PacketReassembliesRequired { get; }

  /// <summary>Gets the number of Internet Protocol (IP) packets that were not successfully reassembled.</summary>
  /// <returns>An `System.Int64` value that specifies the total number of packets that could not be reassembled.</returns>
  public long PacketReassemblyFailures { get; }

  /// <summary>Gets the maximum amount of time within which all fragments of an Internet Protocol (IP) packet must arrive.</summary>
  /// <returns>An `System.Int64` value that specifies the maximum number of milliseconds within which all fragments of a packet must arrive to avoid being discarded.</returns>
  public long PacketReassemblyTimeout { get; }

  /// <summary>Gets the number of Internet Protocol (IP) packets fragmented.</summary>
  /// <returns>An `System.Int64` value that specifies the total number of fragmented packets.</returns>
  public long PacketsFragmented { get; }

  /// <summary>Gets the number of Internet Protocol (IP) packets reassembled.</summary>
  /// <returns>An `System.Int64` value that specifies the total number of fragmented packets that have been successfully reassembled.</returns>
  public long PacketsReassembled { get; }

  /// <summary>Gets the number of Internet Protocol (IP) packets received.</summary>
  /// <returns>An `System.Int64` value that specifies the total number of IP packets received.</returns>
  public long ReceivedPackets { get; }

  /// <summary>Gets the number of Internet Protocol (IP) packets delivered.</summary>
  /// <returns>An `System.Int64` value that specifies the total number of IP packets delivered.</returns>
  public long ReceivedPacketsDelivered { get; }

  /// <summary>Gets the number of Internet Protocol (IP) packets that have been received and discarded.</summary>
  /// <returns>An `System.Int64` value that specifies the total number of incoming packets that have been discarded.</returns>
  public long ReceivedPacketsDiscarded { get; }

  /// <summary>Gets the number of Internet Protocol (IP) packets forwarded.</summary>
  /// <returns>An `System.Int64` value that specifies the total number of forwarded packets.</returns>
  public long ReceivedPacketsForwarded { get; }

  /// <summary>Gets the number of Internet Protocol (IP) packets with address errors that were received.</summary>
  /// <returns>An `System.Int64` value that specifies the total number of IP packets received with errors in the address portion of the header.</returns>
  public long ReceivedPacketsWithAddressErrors { get; }

  /// <summary>Gets the number of Internet Protocol (IP) packets with header errors that were received.</summary>
  /// <returns>An `System.Int64` value that specifies the total number of IP packets received and discarded due to errors in the header.</returns>
  public long ReceivedPacketsWithHeadersErrors { get; }

  /// <summary>Gets the number of Internet Protocol (IP) packets received on the local machine with an unknown protocol in the header.</summary>
  /// <returns>An `System.Int64` value that indicates the total number of IP packets received with an unknown protocol.</returns>
  public long ReceivedPacketsWithUnknownProtocol { get; }
}
