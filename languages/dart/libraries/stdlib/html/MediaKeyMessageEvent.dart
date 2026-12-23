import 'dart:html';

/// Use `MediaKeyMessageEvent` from `dart:html` as a class type.
class MediaKeyMessageEvent extends Event {

  /// Declared by `dart:html`. Use `MediaKeyMessageEvent(String type, Map eventInitDict);` on `MediaKeyMessageEvent`.
  MediaKeyMessageEvent(String type, Map eventInitDict);

  /// Declared by `dart:html`. Use `ByteBuffer? message;` on `MediaKeyMessageEvent`.
  ByteBuffer? message;

  /// Declared by `dart:html`. Use `String? messageType;` on `MediaKeyMessageEvent`.
  String? messageType;

}
