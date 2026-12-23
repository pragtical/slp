import 'dart:io';

/// A listening socket.
///
/// A ServerSocket provides a stream of Socket objects, one for each connection made to the listening socket.
class ServerSocket implements Stream {

  /// The address used by this socket.
  InternetAddress address;

  /// Listens on a given address and port.
  ///
  /// When the returned future completes the server socket is bound to the given `address` and `port` and has started listening on it.
  static Future<ServerSocket> bind(dynamic address, int port, { int backlog = 0, bool v6Only = false, bool shared = false, });

  /// Closes the socket.
  ///
  /// The returned future completes when the socket is fully closed and is no longer bound.
  Future<ServerSocket> close();

  /// The port used by this socket.
  int port;

}
