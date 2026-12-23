import 'dart:html';

/// Use `PresentationConnection` from `dart:html` as a class type.
class PresentationConnection extends EventTarget {

  /// Declared by `dart:html`. Use `String? binaryType;` on `PresentationConnection`.
  String? binaryType;

  /// Declared by `dart:html`. Use `void close();` on `PresentationConnection`.
  void close();

  /// Declared by `dart:html`. Use `String? id;` on `PresentationConnection`.
  String? id;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<MessageEvent> messageEvent;` on `PresentationConnection`.
  static const EventStreamProvider<MessageEvent> messageEvent;

  /// Declared by `dart:html`. Use `Stream<MessageEvent> onMessage;` on `PresentationConnection`.
  Stream<MessageEvent> onMessage;

  /// Declared by `dart:html`. Use `void send(dynamic data_OR_message);` on `PresentationConnection`.
  void send(dynamic data_OR_message);

  /// Declared by `dart:html`. Use `String? state;` on `PresentationConnection`.
  String? state;

  /// Declared by `dart:html`. Use `void terminate();` on `PresentationConnection`.
  void terminate();

  /// Declared by `dart:html`. Use `String? url;` on `PresentationConnection`.
  String? url;

}
