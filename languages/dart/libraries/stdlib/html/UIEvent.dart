import 'dart:html';

/// Use `UIEvent` from `dart:html` as a class type.
class UIEvent extends Event {

  /// Declared by `dart:html`. Use `UIEvent(String type, { Window? view, int detail = 0, bool canBubble = true, bool cancelable = true, });` on `UIEvent`.
  UIEvent(String type, { Window? view, int detail = 0, bool canBubble = true, bool cancelable = true, });

  /// Declared by `dart:html`. Use `int? detail;` on `UIEvent`.
  int? detail;

  /// Declared by `dart:html`. Use `InputDeviceCapabilities? sourceCapabilities;` on `UIEvent`.
  InputDeviceCapabilities? sourceCapabilities;

  /// Declared by `dart:html`. Use `WindowBase? view;` on `UIEvent`.
  WindowBase? view;

}
