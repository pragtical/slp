import 'dart:html';

/// Use `EventSource` from `dart:html` as a class type.
class EventSource extends EventTarget {

  /// Declared by `dart:html`. Use `static const int CLOSED;` on `EventSource`.
  static const int CLOSED;

  /// Declared by `dart:html`. Use `static const int CONNECTING;` on `EventSource`.
  static const int CONNECTING;

  /// Declared by `dart:html`. Use `EventSource(String url, { dynamic withCredentials = false, });` on `EventSource`.
  EventSource(String url, { dynamic withCredentials = false, });

  /// Declared by `dart:html`. Use `static const int OPEN;` on `EventSource`.
  static const int OPEN;

  /// Declared by `dart:html`. Use `void close();` on `EventSource`.
  void close();

  /// Static factory designed to expose `error` events to event handlers that are not necessarily instances of EventSource.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> errorEvent;

  /// Static factory designed to expose `message` events to event handlers that are not necessarily instances of EventSource.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<MessageEvent> messageEvent;

  /// Stream of `error` events handled by this EventSource.
  Stream<Event> onError;

  /// Stream of `message` events handled by this EventSource.
  Stream<MessageEvent> onMessage;

  /// Stream of `open` events handled by this EventSource.
  Stream<Event> onOpen;

  /// Static factory designed to expose `open` events to event handlers that are not necessarily instances of EventSource.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> openEvent;

  /// Declared by `dart:html`. Use `int? readyState;` on `EventSource`.
  int? readyState;

  /// Declared by `dart:html`. Use `String? url;` on `EventSource`.
  String? url;

  /// Declared by `dart:html`. Use `bool? withCredentials;` on `EventSource`.
  bool? withCredentials;

}
