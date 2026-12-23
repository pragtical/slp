import 'dart:io';

/// Control message part of the SocketMessage received by a call to RawSocket.readMessage.
///
/// Control messages could carry different information including ResourceHandle. If ResourceHandles are available as part of this message, they can be extracted via extractHandles.
class SocketControlMessage {

  /// Creates a control message containing the provided `handles`.
  ///
  /// This is used by the sender when it sends handles across the socket. Receiver can extract the handles from the message using extractHandles.
  SocketControlMessage.fromHandles(List<ResourceHandle> handles);

  /// Actual bytes that were passed as part of the control message by the underlying platform.
  ///
  /// The bytes are interpreted differently depending on the level and type. These actual bytes can be used to inspect and interpret non-handle-carrying messages.
  Uint8List data;

  /// Extracts the list of handles embedded in this message.
  ///
  /// This method must only be used to extract handles from messages received on a socket. It must not be used on a socket control message that is created locally, and has not been sent using RawSocket.sendMessage.
  List<ResourceHandle> extractHandles();

  /// A platform specific value used to determine the kind of control message.
  ///
  /// Together with type, these two integers identify the kind of control message in a platform specific way. For example, on Linux certain combinations of these values indicate that this is a control message that carries ResourceHandles.
  int level;

  /// A platform specific value used to determine the kind of control message.
  ///
  /// Together with level, these two integers identify the kind of control message in a platform specific way. For example, on Linux certain combinations of these values indicate that this is a control message that carries ResourceHandles.
  int type;

}
