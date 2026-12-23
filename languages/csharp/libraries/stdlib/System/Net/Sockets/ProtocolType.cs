using System.Net.Sockets;

/// <summary>Specifies the protocols that the `System.Net.Sockets.Socket` class supports.</summary>
public enum ProtocolType {

  /// <summary>Unknown protocol.</summary>
  Unknown,

  /// <summary>Internet Protocol.</summary>
  IP,

  /// <summary>IPv6 Hop by Hop Options header.</summary>
  IPv6HopByHopOptions,

  /// <summary>Unspecified protocol.</summary>
  Unspecified,

  /// <summary>Internet Control Message Protocol.</summary>
  Icmp,

  /// <summary>Internet Group Management Protocol.</summary>
  Igmp,

  /// <summary>Gateway To Gateway Protocol.</summary>
  Ggp,

  /// <summary>Internet Protocol version 4.</summary>
  IPv4,

  /// <summary>Transmission Control Protocol.</summary>
  Tcp,

  /// <summary>PARC Universal Packet Protocol.</summary>
  Pup,

  /// <summary>User Datagram Protocol.</summary>
  Udp,

  /// <summary>Internet Datagram Protocol.</summary>
  Idp,

  /// <summary>Internet Protocol version 6 (IPv6).</summary>
  IPv6,

  /// <summary>IPv6 Routing header.</summary>
  IPv6RoutingHeader,

  /// <summary>IPv6 Fragment header.</summary>
  IPv6FragmentHeader,

  /// <summary>IPv6 Encapsulating Security Payload header.</summary>
  IPSecEncapsulatingSecurityPayload,

  /// <summary>IPv6 Authentication header. For details, see RFC 2292 section 2.2.1, available at https://www.ietf.org.</summary>
  IPSecAuthenticationHeader,

  /// <summary>Internet Control Message Protocol for IPv6.</summary>
  IcmpV6,

  /// <summary>IPv6 No next header.</summary>
  IPv6NoNextHeader,

  /// <summary>IPv6 Destination Options header.</summary>
  IPv6DestinationOptions,

  /// <summary>Net Disk Protocol (unofficial).</summary>
  ND,

  /// <summary>Raw IP packet protocol.</summary>
  Raw,

  /// <summary>Internet Packet Exchange Protocol.</summary>
  Ipx,

  /// <summary>Sequenced Packet Exchange protocol.</summary>
  Spx,

  /// <summary>Sequenced Packet Exchange version 2 protocol.</summary>
  SpxII,
}
