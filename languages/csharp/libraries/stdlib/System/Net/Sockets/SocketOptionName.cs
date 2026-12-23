using System.Net.Sockets;

/// <summary>Defines configuration option names.</summary>
public enum SocketOptionName {

  /// <summary>Close the socket gracefully without lingering.</summary>
  DontLinger,

  /// <summary>Enables a socket to be bound for exclusive access.</summary>
  ExclusiveAddressUse,

  /// <summary>Record debugging information.</summary>
  Debug,

  /// <summary>Specifies the IP options to be inserted into outgoing datagrams.</summary>
  IPOptions,

  /// <summary>Send UDP datagrams with checksum set to zero.</summary>
  NoChecksum,

  /// <summary>Disables the Nagle algorithm for send coalescing.</summary>
  NoDelay,

  /// <summary>The socket is listening.</summary>
  AcceptConnection,

  /// <summary>Use urgent data as defined in RFC-1222. This option can be set only once; after it is set, it cannot be turned off.</summary>
  BsdUrgent,

  /// <summary>Use expedited data as defined in RFC-1222. This option can be set only once; after it is set, it cannot be turned off.</summary>
  Expedited,

  /// <summary>Indicates that the application provides the IP header for outgoing datagrams.</summary>
  HeaderIncluded,

  /// <summary>The number of seconds a TCP connection will remain alive/idle before keepalive probes are sent to the remote.</summary>
  TcpKeepAliveTime,

  /// <summary>Change the IP header type of the service field.</summary>
  TypeOfService,

  /// <summary>Set the IP header Time-to-Live field.</summary>
  IpTimeToLive,

  /// <summary>Allows the socket to be bound to an address that is already in use.</summary>
  ReuseAddress,

  /// <summary>Use keep-alives.</summary>
  KeepAlive,

  /// <summary>Set the interface for outgoing multicast packets.</summary>
  MulticastInterface,

  /// <summary>An IP multicast Time to Live.</summary>
  MulticastTimeToLive,

  /// <summary>An IP multicast loopback.</summary>
  MulticastLoopback,

  /// <summary>Add an IP group membership.</summary>
  AddMembership,

  /// <summary>Drop an IP group membership.</summary>
  DropMembership,

  /// <summary>Do not fragment IP datagrams.</summary>
  DontFragment,

  /// <summary>Join a source group.</summary>
  AddSourceMembership,

  /// <summary>Enables TCP Fast Open as defined in RFC-7413. The actual observed behavior depends on OS configuration and the state of the kernel TCP cookie cache. Using TFO is only recommended in controlled networking environments, meaning that each middlebox (for example, firewall, router, proxy) on the networking path between the client and server is known and can be configured to support TFO. Using TFO outside of controlled environments (such as the open internet) can lead to connectivity issues.</summary>
  FastOpen,

  /// <summary>Do not route; send the packet directly to the interface addresses.</summary>
  DontRoute,

  /// <summary>Drop a source group.</summary>
  DropSourceMembership,

  /// <summary>The number of TCP keep alive probes that will be sent before the connection is terminated.</summary>
  TcpKeepAliveRetryCount,

  /// <summary>Block data from a source.</summary>
  BlockSource,

  /// <summary>The number of seconds a TCP connection will wait for a keepalive response before sending another keepalive probe.</summary>
  TcpKeepAliveInterval,

  /// <summary>Unblock a previously blocked source.</summary>
  UnblockSource,

  /// <summary>Return information about received packets.</summary>
  PacketInformation,

  /// <summary>Set or get the UDP checksum coverage.</summary>
  ChecksumCoverage,

  /// <summary>Specifies the maximum number of router hops for an Internet Protocol version 6 (IPv6) packet. This is similar to Time to Live (TTL) for Internet Protocol version 4.</summary>
  HopLimit,

  /// <summary>Enables restriction of a IPv6 socket to a specified scope, such as addresses with the same link local or site local prefix. This socket option enables applications to place access restrictions on IPv6 sockets. Such restrictions enable an application running on a private LAN to simply and robustly harden itself against external attacks. This socket option widens or narrows the scope of a listening socket, enabling unrestricted access from public and private users when appropriate, or restricting access only to the same site, as required. This socket option has defined protection levels specified in the `System.Net.Sockets.IPProtectionLevel` enumeration.</summary>
  IPProtectionLevel,

  /// <summary>Indicates if a socket created for the AF_INET6 address family is restricted to IPv6 communications only. Sockets created for the AF_INET6 address family may be used for both IPv6 and IPv4 communications. Some applications may want to restrict their use of a socket created for the AF_INET6 address family to IPv6 communications only. When this value is non-zero (the default on Windows), a socket created for the AF_INET6 address family can be used to send and receive IPv6 packets only. When this value is zero, a socket created for the AF_INET6 address family can be used to send and receive packets to and from an IPv6 address or an IPv4 address. Note that the ability to interact with an IPv4 address requires the use of IPv4 mapped addresses. This socket option is supported on Windows Vista or later.</summary>
  IPv6Only,

  /// <summary>Permit sending broadcast messages on the socket.</summary>
  Broadcast,

  /// <summary>Bypass hardware when possible.</summary>
  UseLoopback,

  /// <summary>Linger on close if unsent data is present.</summary>
  Linger,

  /// <summary>Receives out-of-band data in the normal data stream.</summary>
  OutOfBandInline,

  /// <summary>Specifies the total per-socket buffer space reserved for sends. This is unrelated to the maximum message size or the size of a TCP window.</summary>
  SendBuffer,

  /// <summary>Specifies the total per-socket buffer space reserved for receives. This is unrelated to the maximum message size or the size of a TCP window.</summary>
  ReceiveBuffer,

  /// <summary>Specifies the low water mark for `erload:System.Net.Sockets.Socket.Send` operations.</summary>
  SendLowWater,

  /// <summary>Specifies the low water mark for `erload:System.Net.Sockets.Socket.Receive` operations.</summary>
  ReceiveLowWater,

  /// <summary>Send a time-out. This option applies only to synchronous methods; it has no effect on asynchronous methods such as the `System.Net.Sockets.Socket.BeginSend(System.Byte[],System.Int32,System.Int32,System.Net.Sockets.SocketFlags,System.AsyncCallback,System.Object)` method.</summary>
  SendTimeout,

  /// <summary>Receive a time-out. This option applies only to synchronous methods; it has no effect on asynchronous methods such as the `System.Net.Sockets.Socket.BeginSend(System.Byte[],System.Int32,System.Int32,System.Net.Sockets.SocketFlags,System.AsyncCallback,System.Object)` method.</summary>
  ReceiveTimeout,

  /// <summary>Gets the error status and clear.</summary>
  Error,

  /// <summary>Gets the socket type.</summary>
  Type,

  /// <summary>Indicates that the system should defer ephemeral port allocation for outbound connections. This is equivalent to using the Winsock2 SO_REUSE_UNICASTPORT socket option.</summary>
  ReuseUnicastPort,

  /// <summary>Updates an accepted socket's properties by using those of an existing socket. This is equivalent to using the Winsock2 SO_UPDATE_ACCEPT_CONTEXT socket option and is supported only on connection-oriented sockets.</summary>
  UpdateAcceptContext,

  /// <summary>Updates a connected socket's properties by using those of an existing socket. This is equivalent to using the Winsock2 SO_UPDATE_CONNECT_CONTEXT socket option and is supported only on connection-oriented sockets.</summary>
  UpdateConnectContext,

  /// <summary>Not supported; will throw a `System.Net.Sockets.SocketException` if used.</summary>
  MaxConnections,
}
