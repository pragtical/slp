import 'dart:io';

/// A socket message received by a RawDatagramSocket.
///
/// A socket message consists of data bytes and controlMessages.
class SocketMessage {

  /// Declared by `dart:io`. Use `SocketMessage(Uint8List data, List<SocketControlMessage> controlMessages);` on `SocketMessage`.
  SocketMessage(Uint8List data, List<SocketControlMessage> controlMessages);

  /// The control messages sent as part of this socket message.
  ///
  /// This list can be empty.
  List<SocketControlMessage> controlMessages;

  /// The actual bytes of the message.
  Uint8List data;

}
