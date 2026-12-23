import 'dart:html';

/// Use `BroadcastChannel` from `dart:html` as a class type.
class BroadcastChannel extends EventTarget {

  /// Declared by `dart:html`. Use `BroadcastChannel(String name);` on `BroadcastChannel`.
  BroadcastChannel(String name);

  /// Declared by `dart:html`. Use `void close();` on `BroadcastChannel`.
  void close();

  /// Declared by `dart:html`. Use `static const EventStreamProvider<MessageEvent> messageEvent;` on `BroadcastChannel`.
  static const EventStreamProvider<MessageEvent> messageEvent;

  /// Declared by `dart:html`. Use `String? name;` on `BroadcastChannel`.
  String? name;

  /// Declared by `dart:html`. Use `Stream<MessageEvent> onMessage;` on `BroadcastChannel`.
  Stream<MessageEvent> onMessage;

  /// Declared by `dart:html`. Use `void postMessage(Object message);` on `BroadcastChannel`.
  void postMessage(Object message);

}
