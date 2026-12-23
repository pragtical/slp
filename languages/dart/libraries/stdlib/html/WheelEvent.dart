import 'dart:html';

/// Use `WheelEvent` from `dart:html` as a class type.
class WheelEvent extends MouseEvent {

  /// Declared by `dart:html`. Use `static const int DOM_DELTA_LINE;` on `WheelEvent`.
  static const int DOM_DELTA_LINE;

  /// Declared by `dart:html`. Use `static const int DOM_DELTA_PAGE;` on `WheelEvent`.
  static const int DOM_DELTA_PAGE;

  /// Declared by `dart:html`. Use `static const int DOM_DELTA_PIXEL;` on `WheelEvent`.
  static const int DOM_DELTA_PIXEL;

  /// Declared by `dart:html`. Use `WheelEvent(String type, { Window? view, num deltaX = 0, num deltaY = 0, num deltaZ = 0, int deltaMode = 0, int detail = 0, int screenX = 0, int screenY = 0, int clientX = 0, int clientY = 0, int button = 0, bool canBubble = true, bool cancelable = true, bool ctrlKey = false, bool altKey = false, bool shiftKey = false, bool metaKey = false, EventTarget? relatedTarget, });` on `WheelEvent`.
  WheelEvent(String type, { Window? view, num deltaX = 0, num deltaY = 0, num deltaZ = 0, int deltaMode = 0, int detail = 0, int screenX = 0, int screenY = 0, int clientX = 0, int clientY = 0, int button = 0, bool canBubble = true, bool cancelable = true, bool ctrlKey = false, bool altKey = false, bool shiftKey = false, bool metaKey = false, EventTarget? relatedTarget, });

  /// Declared by `dart:html`. Use `int deltaMode;` on `WheelEvent`.
  int deltaMode;

  /// The amount that is expected to scroll horizontally, in units determined by deltaMode.
  ///
  /// See also:
  num deltaX;

  /// The amount that is expected to scroll vertically, in units determined by deltaMode.
  ///
  /// See also:
  num deltaY;

  /// Declared by `dart:html`. Use `num? deltaZ;` on `WheelEvent`.
  num? deltaZ;

}
