using System.Net.Sockets;

/// <summary>Specifies the IO control codes supported by the `System.Net.Sockets.Socket.IOControl(System.Int32,System.Byte[],System.Byte[])` method.</summary>
public enum IOControlCode {

  /// <summary>Replace the oldest queued datagram with an incoming datagram when the incoming message queues are full. This value is equal to the Winsock 2 SIO_ENABLE_CIRCULAR_QUEUEING constant.</summary>
  EnableCircularQueuing,

  /// <summary>Discard the contents of the sending queue. This value is equal to the Winsock 2 SIO_FLUSH constant.</summary>
  Flush,

  /// <summary>Enable receiving notification when the list of local interfaces for the socket's protocol family changes. This value is equal to the Winsock 2 SIO_ADDRESS_LIST_CHANGE constant.</summary>
  AddressListChange,

  /// <summary>Return the number of bytes available for reading. This value is equal to the Winsock 2 FIONREAD constant.</summary>
  DataToRead,

  /// <summary>Return information about out-of-band data waiting to be received. When using this control code on stream sockets, the return value indicates the number of bytes available.</summary>
  OobDataRead,

  /// <summary>Return a SOCKADDR structure that contains the broadcast address for the address family of the current socket. The returned address can be used with the `erload:System.Net.Sockets.Socket.SendTo` method. This value is equal to the Winsock 2 SIO_GET_BROADCAST_ADDRESS constant. This value can be used on User Datagram Protocol (UDP) sockets only.</summary>
  GetBroadcastAddress,

  /// <summary>Return the list of local interfaces that the socket can bind to. This value is equal to the Winsock 2 SIO_ADDRESS_LIST_QUERY constant.</summary>
  AddressListQuery,

  /// <summary>Retrieve the underlying provider's SOCKET handle. This handle can be used to receive plug-and-play event notification. This value is equal to the Winsock 2 SIO_QUERY_TARGET_PNP_HANDLE constant.</summary>
  QueryTargetPnpHandle,

  /// <summary>Enable notification for when data is waiting to be received. This value is equal to the Winsock 2 FIOASYNC constant.</summary>
  AsyncIO,

  /// <summary>Control the blocking behavior of the socket. If the argument specified with this control code is zero, the socket is placed in blocking mode. If the argument is nonzero, the socket is placed in nonblocking mode. This value is equal to the Winsock 2 FIONBIO constant.</summary>
  NonBlockingIO,

  /// <summary>Associate this socket with the specified handle of a companion interface. Refer to the appropriate protocol-specific annex in the Winsock 2 reference or documentation for the particular companion interface for additional details. It is recommended that the Component Object Model (COM) be used instead of this IOCTL to discover and track other interfaces that might be supported by a socket. This control code is present for backward compatibility with systems where COM is not available or cannot be used for some other reason. This value is equal to the Winsock 2 SIO_ASSOCIATE_HANDLE constant.</summary>
  AssociateHandle,

  /// <summary>Control whether multicast data sent by the socket appears as incoming data in the sockets receive queue. This value is equal to the Winsock 2 SIO_MULTIPOINT_LOOPBACK constant.</summary>
  MultipointLoopback,

  /// <summary>Control the number of times a multicast packet can be forwarded by a router, also known as the Time to Live (TTL), or hop count. This value is equal to the Winsock 2 SIO_MULTICAST_SCOPE constant.</summary>
  MulticastScope,

  /// <summary>Set the Quality of Service (QOS) attributes for the socket. QOS defines the bandwidth requirements for the socket. This value is equal to the Winsock 2 SIO_SET_QOS constant.</summary>
  SetQos,

  /// <summary>Set the Quality of Service (QOS) attributes for the socket group. This value is reserved for future use and is equal to the Winsock 2 SIO_SET_GROUP_QOS constant.</summary>
  SetGroupQos,

  /// <summary>Enable receiving notification when the local interface used to access a remote endpoint changes. This value is equal to the Winsock 2 SIO_ROUTING_INTERFACE_CHANGE constant.</summary>
  RoutingInterfaceChange,

  /// <summary>Control whether the socket receives notification when a namespace query becomes invalid. This control code is supported on Windows XP and later operating systems. This value is equal to the Winsock 2 SIO_NSP_NOTIFY_CHANGE constant.</summary>
  NamespaceChange,

  /// <summary>Enable receiving all IPv4 packets on the network. The socket must have address family `System.Net.Sockets.AddressFamily.InterNetwork`, the socket type must be `System.Net.Sockets.SocketType.Raw`, and the protocol type must be `System.Net.Sockets.ProtocolType.IP`. The current user must belong to the Administrators group on the local computer, and the socket must be bound to a specific port. This value is equal to the Winsock 2 SIO_RCVALL constant.</summary>
  ReceiveAll,

  /// <summary>Enable receiving all multicast IPv4 packets on the network. These are packets with destination addresses in the range 224.0.0.0 through 239.255.255.255. The socket must have address family `System.Net.Sockets.AddressFamily.InterNetwork`, the socket type must be `System.Net.Sockets.SocketType.Raw`, and the protocol type must be `System.Net.Sockets.ProtocolType.Udp`. The current user must belong to the Administrators group on the local computer, and the socket must be bound to a specific port. This value is equal to the Winsock 2 SIO_RCVALL_MCAST constant.</summary>
  ReceiveAllMulticast,

  /// <summary>Enable receiving all Internet Group Management Protocol (IGMP) packets on the network. The socket must have address family `System.Net.Sockets.AddressFamily.InterNetwork`, the socket type must be `System.Net.Sockets.SocketType.Raw`, and the protocol type must be `System.Net.Sockets.ProtocolType.Igmp`. The current user must belong to the Administrators group on the local computer, and the socket must be bound to a specific port. This value is equal to the Winsock 2 SIO_RCVALL_IGMPMCAST constant.</summary>
  ReceiveAllIgmpMulticast,

  /// <summary>Control sending TCP keep-alive packets and the interval at which they are sent. For additional information, see RFC 1122 section 4.2.3.6. This value is equal to the Winsock 2 SIO_KEEPALIVE_VALS constant.</summary>
  KeepAliveValues,

  /// <summary>This value is equal to the Winsock 2 SIO_ABSORB_RTRALERT constant.</summary>
  AbsorbRouterAlert,

  /// <summary>Set the interface used for outgoing unicast packets. This value is equal to the Winsock 2 SIO_UCAST_IF constant.</summary>
  UnicastInterface,

  /// <summary>This value is equal to the Winsock 2 SIO_LIMIT_BROADCASTS constant.</summary>
  LimitBroadcasts,

  /// <summary>Bind the socket to a specified interface index. This value is equal to the Winsock 2 SIO_INDEX_BIND constant.</summary>
  BindToInterface,

  /// <summary>Set the interface used for outgoing multicast packets. The interface is identified by its index. This value is equal to the Winsock 2 SIO_INDEX_MCASTIF constant.</summary>
  MulticastInterface,

  /// <summary>Join a multicast group using an interface identified by its index. This value is equal to the Winsock 2 SIO_INDEX_ADD_MCAST constant.</summary>
  AddMulticastGroupOnInterface,

  /// <summary>Remove the socket from a multicast group. This value is equal to the Winsock 2 SIO_INDEX_ADD_MCAST constant.</summary>
  DeleteMulticastGroupFromInterface,

  /// <summary>Obtain provider-specific functions that are not part of the Winsock specification. Functions are specified using their provider-assigned GUID. This value is equal to the Winsock 2 SIO_GET_EXTENSION_FUNCTION_POINTER constant.</summary>
  GetExtensionFunctionPointer,

  /// <summary>Retrieve the QOS structure associated with the socket. This value is equal to the Winsock 2 SIO_GET_QOS constant.</summary>
  GetQos,

  /// <summary>Return the Quality of Service (QOS) attributes for the socket group. This value is reserved for future use, and is equal to the Winsock 2 SIO_GET_GROUP_QOS constant.</summary>
  GetGroupQos,

  /// <summary>Return a handle for the socket that is valid in the context of a companion interface. This value is equal to the Winsock 2 SIO_TRANSLATE_HANDLE constant.</summary>
  TranslateHandle,

  /// <summary>Return the interface addresses that can be used to connect to the specified remote address. This value is equal to the Winsock 2 SIO_ROUTING_INTERFACE_QUERY constant.</summary>
  RoutingInterfaceQuery,

  /// <summary>Sort the structure returned by the `System.Net.Sockets.IOControlCode.AddressListQuery` field and add scope ID information for IPv6 addresses. This control code is supported on Windows XP and later operating systems. This value is equal to the Winsock 2 SIO_ADDRESS_LIST_SORT constant.</summary>
  AddressListSort,
}
