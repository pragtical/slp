import 'dart:io';

/// A listening socket.
///
/// A `RawServerSocket` and provides a stream of low-level RawSocket objects, one for each connection made to the listening socket.
class RawServerSocket implements Stream {

  /// The address used by this socket.
  InternetAddress address;

  /// Listens on a given address and port.
  ///
  /// When the returned future completes the server socket is bound to the given `address` and `port` and has started listening on it.
  static Future<RawServerSocket> bind(dynamic address, int port, { int backlog = 0, bool v6Only = false, bool shared = false, });

  /// Closes the socket.
  ///
  /// The returned future completes when the socket is fully closed and is no longer bound.
  Future<RawServerSocket> close();

  /// The port used by this socket.
  int port;

}
