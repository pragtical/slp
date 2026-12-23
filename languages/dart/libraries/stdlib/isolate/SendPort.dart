import 'dart:isolate';

/// Sends messages to its ReceivePorts.
///
/// SendPorts are created from ReceivePorts. Any message sent through a SendPort is delivered to its corresponding ReceivePort. There might be many SendPorts for the same ReceivePort.
class SendPort implements Capability {

  /// A hash code for this send port that is consistent with the == operator.
  int hashCode;

  /// Tests whether `other` is a SendPort pointing to the same ReceivePort as this one.
  bool operator ==(Object other);

  /// Sends an asynchronous `message` through this send port, to its corresponding ReceivePort.
  ///
  /// If the sending and receiving isolates do not share the same code (an isolate created using Isolate.spawnUri does not share the code of the isolate that spawned it), the transitive object graph of `message` can only contain the following kinds of objects:
  void send(Object? message);

}
