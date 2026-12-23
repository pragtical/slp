import 'dart:io';

/// A server socket providing a stream of low-level RawSecureSockets.
///
/// See RawSecureSocket for more info.
class RawSecureServerSocket extends RawSecureSocket {

  /// The address used by this socket.
  InternetAddress address;

  /// Listens on a provided address and port.
  ///
  /// When the returned future completes, the server socket is bound to the given `address` and `port` and has started listening on it.
  static Future<RawSecureServerSocket> bind(dynamic address, int port, SecurityContext? context, { int backlog = 0, bool v6Only = false, bool requestClientCertificate = false, bool requireClientCertificate = false, List<String>? supportedProtocols, bool shared = false, });

  /// Closes this socket.
  ///
  /// The returned future completes when the socket is fully closed and is no longer bound.
  Future<RawSecureServerSocket> close();

  /// Adds a subscription to this stream.
  ///
  /// Returns a StreamSubscription which handles events from this stream using the provided `onData`, `onError` and `onDone` handlers. The handlers can be changed on the subscription, but they start out as the provided functions.
  StreamSubscription<RawSecureSocket> listen(void onData( RawSecureSocket s )?, { Function? onError, void onDone()?, bool? cancelOnError, });

  /// The port used by this socket.
  int port;

  /// Declared by `dart:io`. Use `bool requestClientCertificate;` on `RawSecureServerSocket`.
  bool requestClientCertificate;

  /// Declared by `dart:io`. Use `bool requireClientCertificate;` on `RawSecureServerSocket`.
  bool requireClientCertificate;

  /// Declared by `dart:io`. Use `List<String>? supportedProtocols;` on `RawSecureServerSocket`.
  List<String>? supportedProtocols;

}
