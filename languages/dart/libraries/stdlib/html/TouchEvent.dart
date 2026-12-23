import 'dart:html';

/// Use `TouchEvent` from `dart:html` as a class type.
class TouchEvent extends UIEvent {

  /// Declared by `dart:html`. Use `TouchEvent(String type, [ Map? eventInitDict ]);` on `TouchEvent`.
  TouchEvent(String type, [ Map? eventInitDict ]);

  /// Declared by `dart:html`. Use `bool? altKey;` on `TouchEvent`.
  bool? altKey;

  /// Declared by `dart:html`. Use `TouchList? changedTouches;` on `TouchEvent`.
  TouchList? changedTouches;

  /// Declared by `dart:html`. Use `bool? ctrlKey;` on `TouchEvent`.
  bool? ctrlKey;

  /// Declared by `dart:html`. Use `bool? metaKey;` on `TouchEvent`.
  bool? metaKey;

  /// Declared by `dart:html`. Use `bool? shiftKey;` on `TouchEvent`.
  bool? shiftKey;

  /// Checks if touch events supported on the current platform.
  bool supported;

  /// Declared by `dart:html`. Use `TouchList? targetTouches;` on `TouchEvent`.
  TouchList? targetTouches;

  /// Declared by `dart:html`. Use `TouchList? touches;` on `TouchEvent`.
  TouchList? touches;

}
