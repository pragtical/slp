using System.Net.Sockets;

/// <summary>Specifies the type of socket that an instance of the `System.Net.Sockets.Socket` class represents.</summary>
public enum SocketType {

  /// <summary>Specifies an unknown `System.Net.Sockets.Socket` type.</summary>
  Unknown,

  /// <summary>Supports reliable, two-way, connection-based byte streams without the duplication of data and without preservation of boundaries. A `System.Net.Sockets.Socket` of this type communicates with a single peer and requires a remote host connection before communication can begin. `System.Net.Sockets.SocketType.Stream` uses the Transmission Control Protocol (`ProtocolType`.`System.Net.Sockets.ProtocolType.Tcp`) and the `AddressFamily`.`System.Net.Sockets.AddressFamily.InterNetwork` address family.</summary>
  Stream,

  /// <summary>Supports datagrams, which are connectionless, unreliable messages of a fixed (typically small) maximum length. Messages might be lost or duplicated and might arrive out of order. A `System.Net.Sockets.Socket` of type `System.Net.Sockets.SocketType.Dgram` requires no connection prior to sending and receiving data, and can communicate with multiple peers. `System.Net.Sockets.SocketType.Dgram` uses the Datagram Protocol (`ProtocolType`.`System.Net.Sockets.ProtocolType.Udp`) and the `AddressFamily`.`System.Net.Sockets.AddressFamily.InterNetwork` address family.</summary>
  Dgram,

  /// <summary>Supports access to the underlying transport protocol. Using `System.Net.Sockets.SocketType.Raw`, you can communicate using protocols like Internet Control Message Protocol (`ProtocolType`.`System.Net.Sockets.ProtocolType.Icmp`) and Internet Group Management Protocol (`ProtocolType`.`System.Net.Sockets.ProtocolType.Igmp`). Your application must provide a complete IP header when sending. Received datagrams return with the IP header and options intact.</summary>
  Raw,

  /// <summary>Supports connectionless, message-oriented, reliably delivered messages, and preserves message boundaries in data. Rdm (Reliably Delivered Messages) messages arrive unduplicated and in order. Furthermore, the sender is notified if messages are lost. If you initialize a `System.Net.Sockets.Socket` using `System.Net.Sockets.SocketType.Rdm`, you do not require a remote host connection before sending and receiving data. With `System.Net.Sockets.SocketType.Rdm`, you can communicate with multiple peers.</summary>
  Rdm,

  /// <summary>Provides connection-oriented and reliable two-way transfer of ordered byte streams across a network. `System.Net.Sockets.SocketType.Seqpacket` does not duplicate data, and it preserves boundaries within the data stream. A `System.Net.Sockets.Socket` of type `System.Net.Sockets.SocketType.Seqpacket` communicates with a single peer and requires a remote host connection before communication can begin.</summary>
  Seqpacket,
}
