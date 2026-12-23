import 'dart:isolate';

/// Together with SendPort, the only means of communication between isolates.
///
/// ReceivePorts have a `sendPort` getter which returns a SendPort. Any message that is sent through this SendPort is delivered to the ReceivePort it has been created from. There, the message is dispatched to the `ReceivePort`'s listener.
class ReceivePort implements Stream {

  /// Creates a ReceivePort from a RawReceivePort.
  ///
  /// The handler of the given `rawPort` is overwritten during the construction of the result.
  ReceivePort.fromRawReceivePort(RawReceivePort rawPort);

  /// Opens a long-lived port for receiving messages.
  ///
  /// A ReceivePort is a non-broadcast stream. This means that it buffers incoming messages until a listener is registered. Only one listener can receive messages. See Stream.asBroadcastStream for transforming the port to a broadcast stream.
  ReceivePort([ String debugName = '' ]);

  /// Closes the receive port.
  ///
  /// No further events will be received by the receive port, or emitted as stream events.
  void close();

  /// Listen for events from Stream.
  ///
  /// See Stream.listen.
  StreamSubscription listen(void onData( dynamic message )?, { Function? onError, void onDone()?, bool? cancelOnError, });

  /// A SendPort which sends messages to this receive port.
  SendPort sendPort;

}
