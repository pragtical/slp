import 'dart:html';

/// Use `MediaKeySession` from `dart:html` as a class type.
class MediaKeySession extends EventTarget {

  /// Declared by `dart:html`. Use `Future close();` on `MediaKeySession`.
  Future close();

  /// Declared by `dart:html`. Use `Future<void> closed;` on `MediaKeySession`.
  Future<void> closed;

  /// Declared by `dart:html`. Use `num? expiration;` on `MediaKeySession`.
  num? expiration;

  /// Declared by `dart:html`. Use `Future generateRequest(String initDataType, dynamic initData);` on `MediaKeySession`.
  Future generateRequest(String initDataType, dynamic initData);

  /// Declared by `dart:html`. Use `MediaKeyStatusMap? keyStatuses;` on `MediaKeySession`.
  MediaKeyStatusMap? keyStatuses;

  /// Declared by `dart:html`. Use `Future load(String sessionId);` on `MediaKeySession`.
  Future load(String sessionId);

  /// Declared by `dart:html`. Use `static const EventStreamProvider<MessageEvent> messageEvent;` on `MediaKeySession`.
  static const EventStreamProvider<MessageEvent> messageEvent;

  /// Declared by `dart:html`. Use `Stream<MessageEvent> onMessage;` on `MediaKeySession`.
  Stream<MessageEvent> onMessage;

  /// Declared by `dart:html`. Use `Future remove();` on `MediaKeySession`.
  Future remove();

  /// Declared by `dart:html`. Use `String? sessionId;` on `MediaKeySession`.
  String? sessionId;

}
