import 'dart:io';

/// Events for the RawDatagramSocket, RawSecureSocket, and RawSocket.
///
/// These event objects are used by the Stream behavior of the sockets (for example RawSocket.listen, RawSocket.forEach) when the socket's state change.
class RawSocketEvent {

  /// An event indicates the socket is closed.
  static const RawSocketEvent closed;

  /// An event indicates the socket is ready to be read.
  static const RawSocketEvent read;

  /// An event indicates the reading from the socket is closed
  static const RawSocketEvent readClosed;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

  /// An event indicates the socket is ready to write.
  static const RawSocketEvent write;

}
