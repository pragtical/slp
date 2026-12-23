import 'dart:html';

/// Use `HashChangeEvent` from `dart:html` as a class type.
class HashChangeEvent extends Event {

  /// Declared by `dart:html`. Use `HashChangeEvent(String type, { bool canBubble = true, bool cancelable = true, String? oldUrl, String? newUrl, });` on `HashChangeEvent`.
  HashChangeEvent(String type, { bool canBubble = true, bool cancelable = true, String? oldUrl, String? newUrl, });

  /// Declared by `dart:html`. Use `String? newUrl;` on `HashChangeEvent`.
  String? newUrl;

  /// Declared by `dart:html`. Use `String? oldUrl;` on `HashChangeEvent`.
  String? oldUrl;

  /// Checks if this type is supported on the current platform.
  bool supported;

}
