import 'dart:html';

/// Use `CustomEvent` from `dart:html` as a class type.
class CustomEvent extends Event {

  /// Declared by `dart:html`. Use `CustomEvent(String type, { bool canBubble = true, bool cancelable = true, Object? detail, });` on `CustomEvent`.
  CustomEvent(String type, { bool canBubble = true, bool cancelable = true, Object? detail, });

  /// Declared by `dart:html`. Use `dynamic detail;` on `CustomEvent`.
  dynamic detail;

}
