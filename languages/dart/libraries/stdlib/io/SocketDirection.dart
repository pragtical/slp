import 'dart:io';

/// The SocketDirection is used as a parameter to Socket.close and RawSocket.close to close a socket in the specified direction(s).
class SocketDirection {

  /// Declared by `dart:io`. Use `static const SocketDirection both;` on `SocketDirection`.
  static const SocketDirection both;

  /// Declared by `dart:io`. Use `static const SocketDirection receive;` on `SocketDirection`.
  static const SocketDirection receive;

  /// Declared by `dart:io`. Use `static const SocketDirection send;` on `SocketDirection`.
  static const SocketDirection send;

}
