import 'dart:html';

/// Use `MessageEvent` from `dart:html` as a class type.
class MessageEvent extends Event {

  /// Declared by `dart:html`. Use `MessageEvent(String type, { bool canBubble = false, bool cancelable = false, Object? data, String? origin, String? lastEventId, Window? source, List<MessagePort> messagePorts = const [], });` on `MessageEvent`.
  MessageEvent(String type, { bool canBubble = false, bool cancelable = false, Object? data, String? origin, String? lastEventId, Window? source, List<MessagePort> messagePorts = const [], });

  /// Declared by `dart:html`. Use `dynamic data;` on `MessageEvent`.
  dynamic data;

  /// Declared by `dart:html`. Use `String lastEventId;` on `MessageEvent`.
  String lastEventId;

  /// Declared by `dart:html`. Use `String origin;` on `MessageEvent`.
  String origin;

  /// Declared by `dart:html`. Use `List<MessagePort> ports;` on `MessageEvent`.
  List<MessagePort> ports;

  /// Declared by `dart:html`. Use `EventTarget? source;` on `MessageEvent`.
  EventTarget? source;

  /// Declared by `dart:html`. Use `String? suborigin;` on `MessageEvent`.
  String? suborigin;

}
