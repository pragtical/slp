import 'dart:html';

/// Use `Worker` from `dart:html` as a class type.
class Worker extends EventTarget implements AbstractWorker {

  /// Declared by `dart:html`. Use `Worker(String scriptUrl);` on `Worker`.
  Worker(String scriptUrl);

  /// Static factory designed to expose `error` events to event handlers that are not necessarily instances of Worker.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> errorEvent;

  /// Static factory designed to expose `message` events to event handlers that are not necessarily instances of Worker.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<MessageEvent> messageEvent;

  /// Stream of `error` events handled by this Worker.
  Stream<Event> onError;

  /// Stream of `message` events handled by this Worker.
  Stream<MessageEvent> onMessage;

  /// Declared by `dart:html`. Use `void postMessage(dynamic message, [ List<Object>? transfer ]);` on `Worker`.
  void postMessage(dynamic message, [ List<Object>? transfer ]);

  /// Checks if this type is supported on the current platform.
  bool supported;

  /// Declared by `dart:html`. Use `void terminate();` on `Worker`.
  void terminate();

}
