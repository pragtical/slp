import 'dart:io';

/// An unbuffered interface to a UDP socket.
///
/// The raw datagram socket delivers a Stream of RawSocketEvents in the same chunks as the underlying operating system receives them.
class RawDatagramSocket extends RawSocketEvent {

  /// The address used by this socket.
  InternetAddress address;

  /// Binds a socket to the given `host` and `port`.
  ///
  /// When the socket is bound and has started listening on `port`, the returned future completes with the RawDatagramSocket of the bound socket.
  static Future<RawDatagramSocket> bind(dynamic host, int port, { bool reuseAddress = true, bool reusePort = false, int ttl = 1, });

  /// Whether IPv4 broadcast is enabled.
  ///
  /// IPv4 broadcast needs to be enabled by the sender for sending IPv4 broadcast packages. By default IPv4 broadcast is disabled.
  bool broadcastEnabled;

  /// Closes the datagram socket.
  void close();

  /// Reads low level information about the RawSocket.
  ///
  /// See RawSocketOption for available options.
  Uint8List getRawOption(RawSocketOption option);

  /// Joins a multicast group.
  ///
  /// If an error occur when trying to join the multicast group, an exception is thrown.
  void joinMulticast(InternetAddress group, [ NetworkInterface? interface ]);

  /// Leaves a multicast group.
  ///
  /// If an error occur when trying to join the multicast group, an exception is thrown.
  void leaveMulticast(InternetAddress group, [ NetworkInterface? interface ]);

  /// The maximum network hops for multicast packages originating from this socket.
  ///
  /// For IPv4 this is referred to as TTL (time to live).
  int multicastHops;

  /// The network interface used for outgoing multicast packages.
  ///
  /// A value of `null` indicate that the system chooses the network interface to use.
  NetworkInterface? multicastInterface;

  /// Whether multicast traffic is looped back to the host.
  ///
  /// By default multicast loopback is enabled.
  bool multicastLoopback;

  /// The port used by this socket.
  int port;

  /// Whether the RawDatagramSocket should listen for RawSocketEvent.read events.
  ///
  /// Default is `true`.
  bool readEventsEnabled;

  /// Receives a datagram.
  ///
  /// Returns `null` if there are no datagrams available.
  Datagram? receive();

  /// Asynchronously sends a datagram.
  ///
  /// Returns the number of bytes written. This will always be either the size of `buffer` or `0`.
  int send(List<int> buffer, InternetAddress address, int port);

  /// Customizes the RawSocket.
  ///
  /// See RawSocketOption for available options.
  void setRawOption(RawSocketOption option);

  /// Whether the RawDatagramSocket should listen for RawSocketEvent.write events.
  ///
  /// Default is `true`. This is a one-shot listener, and writeEventsEnabled must be set to true again to receive another write event.
  bool writeEventsEnabled;

}
