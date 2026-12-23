import 'dart:io';

/// A server socket, providing a stream of high-level Sockets.
///
/// See SecureSocket for more info.
class SecureServerSocket extends SecureSocket implements Stream {

  /// The address used by this socket.
  InternetAddress address;

  /// Listens on a given address and port.
  ///
  /// When the returned future completes, the server socket is bound to the given `address` and `port` and has started listening on it.
  static Future<SecureServerSocket> bind(dynamic address, int port, SecurityContext? context, { int backlog = 0, bool v6Only = false, bool requestClientCertificate = false, bool requireClientCertificate = false, List<String>? supportedProtocols, bool shared = false, });

  /// Closes this socket.
  ///
  /// The returned future completes when the socket is fully closed and is no longer bound.
  Future<SecureServerSocket> close();

  /// Adds a subscription to this stream.
  ///
  /// Returns a StreamSubscription which handles events from this stream using the provided `onData`, `onError` and `onDone` handlers. The handlers can be changed on the subscription, but they start out as the provided functions.
  StreamSubscription<SecureSocket> listen(void onData( SecureSocket socket )?, { Function? onError, void onDone()?, bool? cancelOnError, });

  /// The port used by this socket.
  int port;

}
