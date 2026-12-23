import 'dart:html';

/// Use `MessagePort` from `dart:html` as a class type.
class MessagePort extends EventTarget {

  /// Declared by `dart:html`. Use `void addEventListener(String type, EventListener? listener, [ bool? useCapture ]);` on `MessagePort`.
  void addEventListener(String type, EventListener? listener, [ bool? useCapture ]);

  /// Declared by `dart:html`. Use `void close();` on `MessagePort`.
  void close();

  /// Static factory designed to expose `message` events to event handlers that are not necessarily instances of MessagePort.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<MessageEvent> messageEvent;

  /// Stream of `message` events handled by this MessagePort.
  Stream<MessageEvent> onMessage;

  /// Declared by `dart:html`. Use `void postMessage(dynamic message, [ List<Object>? transfer ]);` on `MessagePort`.
  void postMessage(dynamic message, [ List<Object>? transfer ]);

}
