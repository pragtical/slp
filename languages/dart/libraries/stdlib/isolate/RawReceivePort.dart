import 'dart:isolate';

/// A low-level asynchronous message receiver.
///
/// A RawReceivePort is low level feature, and is not Zone aware. The handler will always be invoked in the Zone.root zone.
class RawReceivePort {

  /// Opens a long-lived port for receiving messages.
  ///
  /// A RawReceivePort is low level and does not work with Zones. It cannot be paused. The data-handler must be set before the first message is received, otherwise the message is lost.
  RawReceivePort([ Function? handler, String debugName = '' ]);

  /// Closes the port.
  ///
  /// After a call to this method, any incoming message is silently dropped. The handler will never be called again.
  void close();

  /// Sets the handler that is invoked for every incoming message.
  ///
  /// The handler is invoked in the Zone.root zone. If the handler should be invoked in the current zone, do:
  set handler;

  /// Whether this RawReceivePort keeps its Isolate alive.
  ///
  /// By default, receive ports keep the Isolate that created them alive until close is called. If keepIsolateAlive is set to `false`, the isolate may close while the port is still open. The port is closed when the isolate closes, and further messages sent by the sendPort are ignored.
  bool keepIsolateAlive;

  /// Returns a SendPort that sends messages to this raw receive port.
  SendPort sendPort;

}
